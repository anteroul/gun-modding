//! Draws a character with OpenGL, inside egui's window.

use std::collections::HashMap;

use eframe::glow::{self, HasContext};
use gunfmt::character::PartModel;

const VERTEX_SHADER: &str = r#"
in vec3 pos;
in vec3 normal;
in vec4 color;
in vec2 uv;
uniform mat4 view_proj;
uniform vec4 turn;   // cos, sin of the yaw; then the same for the pitch
uniform vec3 center;
uniform vec3 scale;
out vec3 v_normal;
out vec4 v_color;
out vec2 v_uv;

vec3 rotate(vec3 p) {
    p = vec3(p.x * turn.x + p.z * turn.y, p.y, p.z * turn.x - p.x * turn.y);
    return vec3(p.x, p.y * turn.z - p.z * turn.w, p.z * turn.z + p.y * turn.w);
}

void main() {
    v_normal = rotate(normal);
    v_color = color;
    v_uv = uv;
    gl_Position = view_proj * vec4(rotate(pos * scale - center), 1.0);
}
"#;

const FRAGMENT_SHADER: &str = r#"
precision highp float;
in vec3 v_normal;
in vec4 v_color;
in vec2 v_uv;
uniform sampler2D tex;
uniform vec3 tint;
// Which alphas to keep. Opaque materials use alpha for shine, so they skip it.
uniform vec2 alpha_range;
out vec4 frag;

void main() {
    vec4 t = texture(tex, v_uv);
    float alpha = 1.0;
    if (alpha_range.y > 0.0) {
        alpha = t.a * min(v_color.a, 1.0);
        if (alpha < alpha_range.x || alpha >= alpha_range.y) discard;
        if (alpha_range.x >= 0.5) alpha = 1.0;
    }
    vec3 n = normalize(gl_FrontFacing ? v_normal : -v_normal);
    float key = max(dot(n, normalize(vec3(0.5, 0.6, 0.8))), 0.0);
    float fill = max(dot(n, normalize(vec3(-0.8, 0.1, 0.5))), 0.0);
    float light = 0.75 + 0.95 * key + 0.35 * fill;
    frag = vec4(t.rgb * v_color.rgb * tint * light, alpha);
}
"#;

/// For a vertical field of view of 30 degrees: 1 / tan(15 degrees).
const FOCAL: f32 = 3.732;
const FLOATS_PER_VERTEX: usize = 12;

struct Batch {
    texture: glow::Texture,
    first: i32,
    count: i32,
    tint: [f32; 3],
    blend: bool,
}

struct Model {
    vao: glow::VertexArray,
    buffers: [glow::Buffer; 2],
    textures: Vec<glow::Texture>,
    batches: Vec<Batch>,
    center: [f32; 3],
    scale: [f32; 3],
    /// Half the height, and the furthest anything gets from the axis it
    /// spins around.
    half_height: f32,
    radius: f32,
    /// How far away the camera must be to see its full height.
    fit_height: f32,
}

/// How to look at the model. Angles are in radians.
#[derive(Clone, Copy)]
pub struct View {
    pub yaw: f32,
    pub pitch: f32,
    /// 1.0 fits the whole model.
    pub zoom: f32,
    /// Width divided by height.
    pub aspect: f32,
}

pub struct Renderer {
    program: glow::Program,
    model: Option<Model>,
}

impl Renderer {
    pub fn new(gl: &glow::Context) -> Result<Renderer, String> {
        let header = if gl.version().is_embedded {
            "#version 300 es\n"
        } else {
            "#version 140\n"
        };
        // SAFETY: plain OpenGL calls, on the thread that owns the context.
        unsafe {
            let program = gl.create_program()?;
            for (kind, source) in [
                (glow::VERTEX_SHADER, VERTEX_SHADER),
                (glow::FRAGMENT_SHADER, FRAGMENT_SHADER),
            ] {
                let shader = gl.create_shader(kind)?;
                gl.shader_source(shader, &format!("{header}{source}"));
                gl.compile_shader(shader);
                if !gl.get_shader_compile_status(shader) {
                    return Err(gl.get_shader_info_log(shader));
                }
                gl.attach_shader(program, shader);
                gl.delete_shader(shader);
            }
            for (i, name) in ["pos", "normal", "color", "uv"].iter().enumerate() {
                gl.bind_attrib_location(program, i as u32, name);
            }
            gl.link_program(program);
            if !gl.get_program_link_status(program) {
                return Err(gl.get_program_info_log(program));
            }
            Ok(Renderer {
                program,
                model: None,
            })
        }
    }

    pub fn clear(&mut self, gl: &glow::Context) {
        if let Some(m) = self.model.take() {
            // SAFETY: these were made with this context and aren't used again.
            unsafe {
                gl.delete_vertex_array(m.vao);
                m.buffers.iter().for_each(|&b| gl.delete_buffer(b));
                m.textures.iter().for_each(|&t| gl.delete_texture(t));
            }
        }
    }

    /// Replace the model.
    pub fn set_model(
        &mut self,
        gl: &glow::Context,
        parts: &[PartModel],
        scale: [f32; 3],
    ) -> Result<(), String> {
        self.clear(gl);

        let mut vertices: Vec<f32> = Vec::new();
        let mut indices: Vec<u32> = Vec::new();
        let mut textures = Vec::new();
        let mut batches = Vec::new();
        let mut min = [f32::MAX; 3];
        let mut max = [f32::MIN; 3];
        // SAFETY: plain OpenGL calls; the slices outlive the uploads.
        unsafe {
            let white = make_texture(gl, 1, 1, &[255; 4])?;
            textures.push(white);
            for part in parts {
                let mut made: HashMap<u32, glow::Texture> = HashMap::new();
                for mesh in &part.skin.meshes {
                    let material = &part.skin.materials[mesh.material];
                    let texture = match made.get(&material.texture) {
                        Some(&t) => t,
                        None => {
                            let found = part.textures.iter().find(|t| t.name == material.texture);
                            let t = match found {
                                Some(t) => {
                                    let t = make_texture(gl, t.width, t.height, &t.rgba)?;
                                    textures.push(t);
                                    t
                                }
                                None => white,
                            };
                            made.insert(material.texture, t);
                            t
                        }
                    };
                    let base = (vertices.len() / FLOATS_PER_VERTEX) as u32;
                    for v in &mesh.vertices {
                        vertices.extend(v.pos.iter().chain(&v.normal).chain(&v.color).chain(&v.uv));
                        for i in 0..3 {
                            min[i] = min[i].min(v.pos[i] * scale[i]);
                            max[i] = max[i].max(v.pos[i] * scale[i]);
                        }
                    }
                    batches.push(Batch {
                        texture,
                        first: indices.len() as i32 * 4,
                        count: mesh.indices.len() as i32,
                        tint: material.color,
                        blend: material.blend,
                    });
                    indices.extend(mesh.indices.iter().map(|i| i + base));
                }
            }
            if vertices.is_empty() {
                textures.iter().for_each(|&t| gl.delete_texture(t));
                return Err("the model is empty".into());
            }

            let vao = gl.create_vertex_array()?;
            gl.bind_vertex_array(Some(vao));
            let buffers = [gl.create_buffer()?, gl.create_buffer()?];
            gl.bind_buffer(glow::ARRAY_BUFFER, Some(buffers[0]));
            gl.buffer_data_u8_slice(
                glow::ARRAY_BUFFER,
                &vertices
                    .iter()
                    .flat_map(|f| f.to_ne_bytes())
                    .collect::<Vec<u8>>(),
                glow::STATIC_DRAW,
            );
            gl.bind_buffer(glow::ELEMENT_ARRAY_BUFFER, Some(buffers[1]));
            gl.buffer_data_u8_slice(
                glow::ELEMENT_ARRAY_BUFFER,
                &indices
                    .iter()
                    .flat_map(|i| i.to_ne_bytes())
                    .collect::<Vec<u8>>(),
                glow::STATIC_DRAW,
            );
            let mut offset = 0;
            for (i, size) in [3, 3, 4, 2].into_iter().enumerate() {
                gl.enable_vertex_attrib_array(i as u32);
                gl.vertex_attrib_pointer_f32(
                    i as u32,
                    size,
                    glow::FLOAT,
                    false,
                    FLOATS_PER_VERTEX as i32 * 4,
                    offset,
                );
                offset += size * 4;
            }
            gl.bind_vertex_array(None);
            gl.bind_buffer(glow::ARRAY_BUFFER, None);

            let center: [f32; 3] = std::array::from_fn(|i| (min[i] + max[i]) / 2.0);
            let (mut radius, mut fit_height) = (0f32, 0f32);
            for v in vertices.as_chunks::<FLOATS_PER_VERTEX>().0 {
                let [x, y, z] = std::array::from_fn(|i| v[i] * scale[i] - center[i]);
                radius = radius.max(x.hypot(z));
                fit_height = fit_height.max(x.hypot(z) + y.abs() * FOCAL);
            }
            self.model = Some(Model {
                vao,
                buffers,
                textures,
                batches,
                center,
                scale,
                half_height: (max[1] - min[1]) / 2.0,
                radius,
                fit_height,
            });
        }
        Ok(())
    }

    /// Draw into the current viewport.
    pub fn paint(&self, gl: &glow::Context, view: View) {
        let Some(m) = &self.model else { return };

        // Far enough away that the model fits all the way around.
        let across = FOCAL / view.aspect;
        let distance = m.fit_height.max(m.radius * across.hypot(1.0)) * 1.06 / view.zoom;
        let (sin, cos) = view.pitch.sin_cos();
        let bound = m.radius.hypot(m.half_height);
        let near = (distance - bound).max(distance * 0.02);
        let far = distance + bound;
        #[rustfmt::skip]
        let view_proj = [
            across, 0.0, 0.0, 0.0,
            0.0, FOCAL, 0.0, 0.0,
            0.0, 0.0, (far + near) / (near - far), -1.0,
            0.0, 0.0, (2.0 * far * near - distance * (far + near)) / (near - far), distance,
        ];

        // SAFETY: plain OpenGL calls. egui sets its own state again after.
        unsafe {
            gl.enable(glow::DEPTH_TEST);
            gl.depth_func(glow::LEQUAL);
            gl.depth_mask(true);
            gl.clear_depth_f32(1.0);
            gl.clear(glow::DEPTH_BUFFER_BIT);
            gl.disable(glow::CULL_FACE);
            gl.blend_func(glow::SRC_ALPHA, glow::ONE_MINUS_SRC_ALPHA);

            gl.use_program(Some(self.program));
            let at = |name| gl.get_uniform_location(self.program, name);
            gl.uniform_matrix_4_f32_slice(at("view_proj").as_ref(), false, &view_proj);
            let (ys, yc) = view.yaw.sin_cos();
            gl.uniform_4_f32(at("turn").as_ref(), yc, ys, cos, sin);
            gl.uniform_3_f32_slice(at("center").as_ref(), &m.center);
            gl.uniform_3_f32_slice(at("scale").as_ref(), &m.scale);
            gl.uniform_1_i32(at("tex").as_ref(), 0);
            gl.active_texture(glow::TEXTURE0);
            gl.bind_vertex_array(Some(m.vao));

            // Hair and fringes: first their solid middles, then the soft
            // edges on top, so that they needn't be sorted.
            for (blend, range) in [(false, [0.0, 0.0]), (true, [0.5, 9.0]), (true, [0.02, 0.5])] {
                let soft = range == [0.02, 0.5];
                gl.depth_mask(!soft);
                if soft {
                    gl.enable(glow::BLEND);
                } else {
                    gl.disable(glow::BLEND);
                }
                gl.uniform_2_f32_slice(at("alpha_range").as_ref(), &range);
                for b in m.batches.iter().filter(|b| b.blend == blend) {
                    gl.bind_texture(glow::TEXTURE_2D, Some(b.texture));
                    gl.uniform_3_f32_slice(at("tint").as_ref(), &b.tint);
                    gl.draw_elements(glow::TRIANGLES, b.count, glow::UNSIGNED_INT, b.first);
                }
            }

            gl.depth_mask(true);
            gl.disable(glow::DEPTH_TEST);
            gl.enable(glow::BLEND);
            gl.bind_vertex_array(None);
            gl.use_program(None);
        }
    }

    pub fn destroy(&mut self, gl: &glow::Context) {
        self.clear(gl);
        // SAFETY: the program was made with this context.
        unsafe { gl.delete_program(self.program) }
    }
}

/// # Safety
/// The context must be current.
unsafe fn make_texture(
    gl: &glow::Context,
    width: usize,
    height: usize,
    rgba: &[u8],
) -> Result<glow::Texture, String> {
    unsafe {
        let t = gl.create_texture()?;
        gl.bind_texture(glow::TEXTURE_2D, Some(t));
        gl.tex_image_2d(
            glow::TEXTURE_2D,
            0,
            glow::RGBA8 as i32,
            width as i32,
            height as i32,
            0,
            glow::RGBA,
            glow::UNSIGNED_BYTE,
            glow::PixelUnpackData::Slice(Some(rgba)),
        );
        gl.generate_mipmap(glow::TEXTURE_2D);
        for (key, value) in [
            (glow::TEXTURE_MIN_FILTER, glow::LINEAR_MIPMAP_LINEAR),
            (glow::TEXTURE_MAG_FILTER, glow::LINEAR),
            (glow::TEXTURE_WRAP_S, glow::REPEAT),
            (glow::TEXTURE_WRAP_T, glow::REPEAT),
        ] {
            gl.tex_parameter_i32(glow::TEXTURE_2D, key, value as i32);
        }
        gl.bind_texture(glow::TEXTURE_2D, None);
        Ok(t)
    }
}
