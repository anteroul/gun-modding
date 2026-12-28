// The bottles of the bottle shooter: the game's own, but they tell who broke them. The
// nodes have to be bouncy, or no bullet hits them.
Object_Afterword_Bottle = {
    collisionmode = Geometry
    model = "Props\Bottle01\Bottle01.mdl"
    contacts = [
        (3.03421, 0.0, 2.90647)
        (-2.50269, 0.0, 3.07035)
        (3.03421, 0.0, -2.88289)
        (-2.50269, 0.0, -2.91537)
        (0.0, 18.9189, 0.0)
    ]
    center_of_mass = (0.0, 0.0, 0.0)
    coeff_restitution = 0.4
    coeff_friction = 0.5
    skater_collision_impulse_factor = 1.0
    skater_collision_rotation_factor = 1.0
    skater_collision_assent = 25.0
    skater_collision_radius = 48.0
    bouncescript = Bottle_Bounce
    hitscript = afterword_bottle_hit
    soundtype = BottleNonBreak
}
