//! Shows every character model in GUN: a list on the right, and the selected
//! character slowly turning on the left.

mod render;

use std::path::PathBuf;
use std::sync::{Arc, Mutex};

use anyhow::{bail, Context as _, Result};
use clap::Parser;
use eframe::egui::{self, Color32, Key, RichText};
use gunfmt::character::{Catalog, Group, PartModel};

use render::{Renderer, View};

/// Seconds per turn.
const TURN_TIME: f32 = 20.0;
const START_YAW: f32 = 0.4;
const START_PITCH: f32 = 0.08;
const BACKGROUND: Color32 = Color32::from_rgb(38, 42, 50);

#[derive(Parser)]
#[command(about = "View the character models of GUN (2005)", version)]
struct Cli {
    /// Game install directory (contains Gun.exe and data/).
    #[arg(long, env = "GUN_DIR")]
    game_dir: Option<PathBuf>,
    /// Character to show first; part of its name is enough.
    character: Option<String>,
}

fn main() -> Result<()> {
    let cli = Cli::parse();
    let dir = match cli.game_dir {
        Some(d) => d,
        None => PathBuf::from(std::env::var_os("HOME").context("HOME not set")?)
            .join(".local/share/Steam/steamapps/common/GUN"),
    };
    if !dir.join("data").is_dir() {
        bail!(
            "{} doesn't look like a GUN install; pass --game-dir or set GUN_DIR",
            dir.display()
        );
    }
    let catalog = Catalog::load(&dir)?;
    let selected = match &cli.character {
        Some(want) => {
            let find = |exact: bool| {
                catalog.characters.iter().position(|c| {
                    let (name, want) = (c.name.to_lowercase(), want.to_lowercase());
                    if exact {
                        name == want
                    } else {
                        name.contains(&want)
                    }
                })
            };
            match find(true).or_else(|| find(false)) {
                Some(i) => i,
                None => bail!("no character is called {want:?}"),
            }
        }
        None => 0,
    };
    if catalog.characters.is_empty() {
        bail!("no characters found in {}", dir.display());
    }

    let options = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_title("GUN characters")
            .with_app_id("gun-viewer")
            .with_inner_size([1100.0, 760.0])
            .with_min_inner_size([560.0, 360.0]),
        depth_buffer: 24,
        multisampling: 4,
        ..Default::default()
    };
    eframe::run_native(
        "gun-viewer",
        options,
        Box::new(move |cc| Ok(Box::new(App::new(cc, catalog, selected)?))),
    )
    .map_err(|e| anyhow::anyhow!("can't open the window: {e}"))
}

struct App {
    catalog: Catalog,
    renderer: Arc<Mutex<Renderer>>,
    selected: usize,
    /// Set when `selected` or its look changed and the model must be loaded.
    stale: bool,
    /// Bring the selected row into view.
    scroll: bool,
    error: Option<String>,
    triangles: usize,
    filter: String,
    /// State of the random number generator behind "Another look".
    seed: u64,
    spin: bool,
    yaw: f32,
    pitch: f32,
    zoom: f32,
}

impl App {
    fn new(
        cc: &eframe::CreationContext<'_>,
        catalog: Catalog,
        selected: usize,
    ) -> Result<App, String> {
        let gl = cc.gl.as_ref().ok_or("OpenGL isn't available")?;
        cc.egui_ctx.set_theme(egui::Theme::Dark);
        Ok(App {
            catalog,
            renderer: Arc::new(Mutex::new(Renderer::new(gl)?)),
            selected,
            stale: true,
            scroll: true,
            error: None,
            triangles: 0,
            filter: String::new(),
            seed: 0,
            spin: true,
            yaw: START_YAW,
            pitch: START_PITCH,
            zoom: 1.0,
        })
    }

    fn select(&mut self, i: usize) {
        if i != self.selected {
            self.selected = i;
            self.stale = true;
            self.seed = 0;
            self.yaw = START_YAW;
            self.pitch = START_PITCH;
            self.zoom = 1.0;
        }
    }

    fn load(&mut self, gl: &eframe::glow::Context) {
        self.stale = false;
        let c = &self.catalog.characters[self.selected];
        let mut state = self.seed;
        // Look 0 takes the first of everything.
        let look = c.look(|n| {
            if self.seed == 0 {
                return 0;
            }
            state = state
                .wrapping_mul(6364136223846793005)
                .wrapping_add(1442695040888963407);
            (state >> 33) as usize % n
        });
        let mut renderer = self.renderer.lock().unwrap();
        let result = look
            .into_iter()
            .map(|p| self.catalog.load_part(p).map_err(|e| e.to_string()))
            .collect::<Result<Vec<PartModel>, String>>()
            .and_then(|parts| {
                self.triangles = parts
                    .iter()
                    .flat_map(|p| &p.skin.meshes)
                    .map(|m| m.indices.len() / 3)
                    .sum();
                renderer.set_model(gl, &parts, c.scale)
            });
        self.error = result.err();
        if self.error.is_some() {
            renderer.clear(gl);
        }
    }

    fn list(&mut self, ui: &mut egui::Ui) {
        ui.add_space(8.0);
        ui.add(
            egui::TextEdit::singleline(&mut self.filter)
                .hint_text("Search")
                .desired_width(f32::INFINITY),
        );
        ui.add_space(4.0);

        let filter = self.filter.trim().to_lowercase();
        let shown: Vec<usize> = (0..self.catalog.characters.len())
            .filter(|&i| {
                self.catalog.characters[i]
                    .name
                    .to_lowercase()
                    .contains(&filter)
            })
            .collect();

        let step = ui.input_mut(|i| {
            let mut pressed =
                |key, by: isize| i.count_and_consume_key(egui::Modifiers::NONE, key) as isize * by;
            pressed(Key::ArrowDown, 1)
                + pressed(Key::ArrowUp, -1)
                + pressed(Key::PageDown, 15)
                + pressed(Key::PageUp, -15)
        });
        if step != 0 && !shown.is_empty() {
            let next = match shown.iter().position(|&i| i == self.selected) {
                Some(at) => at.saturating_add_signed(step).min(shown.len() - 1),
                None => 0,
            };
            self.select(shown[next]);
            self.scroll = true;
        }

        ui.spacing_mut().scroll = egui::style::ScrollStyle::solid();
        ui.spacing_mut().scroll.bar_width = 12.0;
        egui::ScrollArea::vertical()
            .auto_shrink(false)
            .scroll_bar_visibility(egui::scroll_area::ScrollBarVisibility::AlwaysVisible)
            .show(ui, |ui| {
                ui.with_layout(egui::Layout::top_down_justified(egui::Align::LEFT), |ui| {
                    self.rows(ui, &shown, &filter);
                });
            });
    }

    fn rows(&mut self, ui: &mut egui::Ui, shown: &[usize], filter: &str) {
        let mut group = None;
        for &i in shown {
            let c = &self.catalog.characters[i];
            if group != Some(c.group) {
                group = Some(c.group);
                ui.add_space(8.0);
                ui.strong(match c.group {
                    Group::People => "People",
                    Group::Animals => "Animals",
                    Group::Cutscene => "Cutscene models",
                    Group::Unused => "Unused models",
                });
            }
            let row = ui.selectable_label(i == self.selected, &c.name);
            if i == self.selected && std::mem::take(&mut self.scroll) {
                row.scroll_to_me(Some(egui::Align::Center));
            }
            if row.clicked() {
                self.select(i);
            }
        }
        if shown.is_empty() {
            ui.weak("No character has that name.");
        }

        let missing: Vec<&String> = self
            .catalog
            .missing
            .iter()
            .filter(|n| n.to_lowercase().contains(filter))
            .collect();
        if !missing.is_empty() {
            ui.add_space(8.0);
            ui.collapsing(format!("Not in the game files ({})", missing.len()), |ui| {
                ui.weak("The scripts mention these, but their models didn't ship.");
                for n in missing {
                    ui.weak(n);
                }
            });
        }
        ui.add_space(8.0);
    }

    fn stage(&mut self, ui: &mut egui::Ui) {
        let (rect, area) = ui.allocate_exact_size(ui.available_size(), egui::Sense::drag());
        if area.dragged() {
            let d = area.drag_delta();
            self.yaw += d.x * 0.01;
            self.pitch = (self.pitch + d.y * 0.01).clamp(-1.4, 1.4);
        } else if self.spin {
            let dt = ui.input(|i| i.stable_dt).min(0.1);
            self.yaw += dt * std::f32::consts::TAU / TURN_TIME;
        }
        self.yaw %= std::f32::consts::TAU;
        if area.contains_pointer() {
            let wheel = ui.input(|i| i.smooth_scroll_delta.y);
            self.zoom = (self.zoom * (wheel * 0.003).exp()).clamp(0.5, 8.0);
        }

        let view = View {
            yaw: self.yaw,
            pitch: self.pitch,
            zoom: self.zoom,
            aspect: rect.width() / rect.height().max(1.0),
        };
        let renderer = self.renderer.clone();
        ui.painter().add(egui::PaintCallback {
            rect,
            callback: Arc::new(eframe::egui_glow::CallbackFn::new(move |_, painter| {
                renderer.lock().unwrap().paint(painter.gl(), view);
            })),
        });

        let c = &self.catalog.characters[self.selected];
        let (name, choices) = (c.name.clone(), c.choices());
        let mut overlay = ui.new_child(egui::UiBuilder::new().max_rect(rect.shrink(16.0)));
        overlay.label(RichText::new(name).size(24.0).strong());
        match &self.error {
            Some(e) => overlay.colored_label(overlay.visuals().error_fg_color, e),
            None => overlay.weak(format!("{} triangles", self.triangles)),
        };
        overlay.with_layout(egui::Layout::bottom_up(egui::Align::LEFT), |ui| {
            ui.horizontal(|ui| {
                ui.checkbox(&mut self.spin, "Spin");
                if choices > 0
                    && ui
                        .button("Another look")
                        .on_hover_text("The game picks this character's parts at random")
                        .clicked()
                {
                    self.seed += 1;
                    self.stale = true;
                }
                ui.weak("Drag to turn, scroll to zoom");
            });
        });
    }
}

impl eframe::App for App {
    fn ui(&mut self, ui: &mut egui::Ui, frame: &mut eframe::Frame) {
        egui::Panel::right("characters")
            .default_size(290.0)
            .size_range(200.0..=500.0)
            .show(ui, |ui| self.list(ui));
        if self.stale {
            if let Some(gl) = frame.gl() {
                self.load(gl);
            }
        }
        egui::CentralPanel::no_frame()
            .frame(egui::Frame::new().fill(BACKGROUND))
            .show(ui, |ui| self.stage(ui));
        if self.spin {
            ui.ctx().request_repaint();
        }
    }

    fn on_exit(&mut self, gl: Option<&eframe::glow::Context>) {
        if let Some(gl) = gl {
            self.renderer.lock().unwrap().destroy(gl);
        }
    }
}
