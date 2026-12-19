
local ENTITY = FindMetaTable("Entity")

local COLOR_A0A0A0C8 = Color(160, 160, 160, 200)
local COLOR_FFDC50 = Color(255, 220, 80)
local COLOR_FFFFFF = Color(255, 255, 255, 255)
local VECTOR_1_1_1 = Vector(1, 1, 1)

CSGOKnives = CSGOKnives or {}
CSGOKnives.Patterns = CSGOKnives.Patterns or {}
local P = CSGOKnives.Patterns

local MAT = "models/csgo_knife/"

P.Patterns = {
    fade = {
        weights = { MAT .. "cs2_fade_w1", MAT .. "cs2_fade_w2", MAT .. "cs2_fade_w3" },
        clamp = true,
    },
    smoke2 = {
        weights = { MAT .. "cs2_smoke2_w1", MAT .. "cs2_smoke2_w2", MAT .. "cs2_smoke2_w3" },
    },
    oiled = {
        image = MAT .. "cs2_oiled",
    },
    webs = { weights = { MAT .. "cs2_webs_w1", MAT .. "cs2_webs_w2", MAT .. "cs2_webs_w3" } },
    camo_wood = { weights = { MAT .. "cs2_camo_wood_w1", MAT .. "cs2_camo_wood_w2", MAT .. "cs2_camo_wood_w3" } },
    ddpat = { weights = { MAT .. "cs2_ddpat_w1", MAT .. "cs2_ddpat_w2", MAT .. "cs2_ddpat_w3" } },
    zebra = { weights = { MAT .. "cs2_zebra_w1", MAT .. "cs2_zebra_w2", MAT .. "cs2_zebra_w3" } },
    tiger = { weights = { MAT .. "cs2_tiger_w1", MAT .. "cs2_tiger_w2", MAT .. "cs2_tiger_w3" } },
    stealth = { weights = { MAT .. "cs2_stealth_w1", MAT .. "cs2_stealth_w2", MAT .. "cs2_stealth_w3" } },
    damascus = { image = MAT .. "cs2_damascus" },
    watermarked = { image = MAT .. "cs2_watermarked" },
    steel = { image = MAT .. "cs2_steel" },
    rustcoat = { image = MAT .. "cs2_rustcoat" },
    smoke = { weights = { MAT .. "cs2_smoke_w1", MAT .. "cs2_smoke_w2", MAT .. "cs2_smoke_w3" } },
    dapple = { weights = { MAT .. "cs2_dapple_w1", MAT .. "cs2_dapple_w2", MAT .. "cs2_dapple_w3" } },
    chainlink = { weights = { MAT .. "cs2_chainlink_w1", MAT .. "cs2_chainlink_w2", MAT .. "cs2_chainlink_w3" } },
    tape = { weights = { MAT .. "cs2_tape_w1", MAT .. "cs2_tape_w2", MAT .. "cs2_tape_w3" } },
    forced = { image = MAT .. "cs2_forced" },
    triangles = { weights = { MAT .. "cs2_triangles_w1", MAT .. "cs2_triangles_w2", MAT .. "cs2_triangles_w3" } },
    neontiger = { weights = { MAT .. "cs2_neontiger_w1", MAT .. "cs2_neontiger_w2", MAT .. "cs2_neontiger_w3" } },
    leopard = { weights = { MAT .. "cs2_leopard_w1", MAT .. "cs2_leopard_w2", MAT .. "cs2_leopard_w3" } },
    digicamo = { weights = { MAT .. "cs2_digicamo_w1", MAT .. "cs2_digicamo_w2", MAT .. "cs2_digicamo_w3" } },
    hexgrid = { weights = { MAT .. "cs2_hexgrid_w1", MAT .. "cs2_hexgrid_w2", MAT .. "cs2_hexgrid_w3" } },
    kintsugi = { weights = { MAT .. "cs2_kintsugi_w1", MAT .. "cs2_kintsugi_w2", MAT .. "cs2_kintsugi_w3" } },
    dragonscale = { weights = { MAT .. "cs2_dragonscale_w1", MAT .. "cs2_dragonscale_w2", MAT .. "cs2_dragonscale_w3" } },
    carbon = { weights = { MAT .. "cs2_carbon_w1", MAT .. "cs2_carbon_w2", MAT .. "cs2_carbon_w3" } },
    agate = { weights = { MAT .. "cs2_agate_w1", MAT .. "cs2_agate_w2", MAT .. "cs2_agate_w3" } },
    gilded = { weights = { MAT .. "cs2_gilded_w1", MAT .. "cs2_gilded_w2", MAT .. "cs2_gilded_w3" } },
}

local function C(r, g, b) return { r, g, b } end

local SPECIAL_PINK, SPECIAL_BLUE = C(0.68, 0.19, 0.41), C(0.25, 0.26, 0.73)
local SPECIAL_GREEN, SPECIAL_CYAN = C(0.15, 0.91, 0.44), C(0.17, 0.92, 0.94)
local SHADE_PINK, SHADE_PURPLE, SHADE_BLUE, SHADE_TEAL = C(0.9, 0.12, 0.45), C(0.45, 0.1, 0.85), C(0.12, 0.2, 0.95), C(0.05, 0.55, 0.5)
local SHADE_GREEN, SHADE_YELLOW, SHADE_CYAN, SHADE_DARK = C(0.1, 0.95, 0.3), C(0.75, 0.9, 0.15), C(0.05, 0.85, 0.95), C(0.03, 0.04, 0.08)

P.Skins = {
    fade = {
        brightness = 0.7,
        name = "Fade", pattern = "fade", roll = "fade", exact = true, stretch = 1.0, start = 0, shift = 0, range = 0.3,
        colors = { C(0.1834, 0.162, 0.1562), C(0.442, 0.3658, 0.0), C(0.3671, 0.0137, 0.0705), C(0.1211, 0.1209, 0.223) },
        variants = {
            { name = "Blue Heavy", chance = 0.1, colors = { C(0.1834, 0.162, 0.1562), C(0.30, 0.28, 0.10), C(0.24, 0.02, 0.24), C(0.07, 0.14, 0.45) } },
            { name = "Red Heavy", chance = 0.1, colors = { C(0.1834, 0.162, 0.1562), C(0.48, 0.20, 0.0), C(0.47, 0.0, 0.04), C(0.26, 0.02, 0.17) } },
            { name = "Yellow Heavy", chance = 0.1, colors = { C(0.1834, 0.162, 0.1562), C(0.55, 0.47, 0.0), C(0.46, 0.19, 0.0), C(0.30, 0.09, 0.15) } },
            { name = "Full Blue", chance = 0.02, colors = { C(0.1834, 0.162, 0.1562), C(0.10, 0.30, 0.45), C(0.14, 0.06, 0.42), C(0.04, 0.08, 0.55) } },
            { name = "Full Red", chance = 0.02, colors = { C(0.1834, 0.162, 0.1562), C(0.50, 0.08, 0.0), C(0.46, 0.0, 0.02), C(0.32, 0.0, 0.08) } },
            { name = "Full Gold", chance = 0.02, colors = { C(0.1834, 0.162, 0.1562), C(0.58, 0.48, 0.0), C(0.52, 0.31, 0.0), C(0.42, 0.20, 0.02) } },
        },
    },
    case = {
        brightness = 1, wearStyle = "both",
        name = "Case Hardened", pattern = "oiled", roll = "offset_rotate", scale = 0.5, rot = 0,
        gain = { 0.4831, 0.6369, 0.9114 }, add = { 0.0686, -0.0709, -0.2299 },
    },
    chromatic_case = {
        brightness = 1, wearStyle = "both",
        name = "Chromatic Case Hardened", pattern = "oiled", roll = "offset_rotate", scale = 0.5, rot = 0,
        gain = { 0.62, 0.42, 1.05 }, add = { 0.10, -0.02, -0.18 },
        variants = {
            { name = "Blue Gem", chance = 0.03, gain = { 0.2, 0.45, 1.15 }, add = { 0.0, 0.02, 0.05 } },
            { name = "Gold Gem", chance = 0.02, gain = { 1.05, 0.8, 0.25 }, add = { 0.08, 0.03, -0.05 } },
            { name = "Purple Haze", chance = 0.08, gain = { 0.8, 0.3, 1.05 }, add = { 0.06, -0.02, 0.0 } },
            { name = "Fire", chance = 0.08, gain = { 1.15, 0.45, 0.15 }, add = { 0.05, -0.02, -0.05 } },
        },
    },
    neon_tiger = {
        brightness = 1, name = "Tiger Stripe Neon", pattern = "neontiger", roll = "offset", exact = true, scale = 1.0, rot = 300,
        colors = { C(1.0, 0.1, 0.6), C(0.05, 0.9, 1.0), C(1.0, 0.85, 1.0), C(0.02, 0.02, 0.03) },
        variants = {
            { name = "Toxic", chance = 0.15, colors = { C(0.45, 1.0, 0.05), C(1.0, 0.9, 0.05), C(0.9, 1.0, 0.8), C(0.02, 0.02, 0.03) } },
            { name = "Sunset", chance = 0.15, colors = { C(1.0, 0.45, 0.05), C(0.85, 0.1, 0.55), C(1.0, 0.9, 0.7), C(0.02, 0.02, 0.03) } },
            { name = "Ultraviolet", chance = 0.05, colors = { C(0.45, 0.05, 1.0), C(0.05, 0.25, 1.0), C(0.85, 0.75, 1.0), C(0.01, 0.01, 0.03) } },
        },
    },
    zebra_pop = {
        brightness = 1, name = "Zebra Pop", pattern = "zebra", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(1.0, 0.35, 0.7), C(1.0, 0.35, 0.7), C(0.25, 0.05, 0.35), C(0.25, 0.05, 0.35) },
        variants = {
            { name = "Lime", chance = 0.2, colors = { C(0.6, 1.0, 0.1), C(0.6, 1.0, 0.1), C(0.03, 0.06, 0.02), C(0.03, 0.06, 0.02) } },
            { name = "Ice", chance = 0.2, colors = { C(0.6, 0.95, 1.0), C(0.6, 0.95, 1.0), C(0.04, 0.1, 0.3), C(0.04, 0.1, 0.3) } },
            { name = "Sunset", chance = 0.15, colors = { C(1.0, 0.6, 0.15), C(1.0, 0.6, 0.15), C(0.55, 0.05, 0.3), C(0.55, 0.05, 0.3) } },
        },
    },
    leopard_pop = {
        brightness = 1, name = "Leopard Pop", pattern = "leopard", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(1.0, 0.45, 0.75), C(0.75, 0.2, 0.85), C(0.12, 0.02, 0.15), C(0.12, 0.02, 0.15) },
        variants = {
            { name = "Mint", chance = 0.2, colors = { C(0.55, 1.0, 0.85), C(0.1, 0.75, 0.6), C(0.02, 0.15, 0.12), C(0.02, 0.15, 0.12) } },
            { name = "Lemon", chance = 0.2, colors = { C(1.0, 0.95, 0.4), C(1.0, 0.6, 0.1), C(0.2, 0.08, 0.02), C(0.2, 0.08, 0.02) } },
            { name = "Grape", chance = 0.15, colors = { C(0.65, 0.45, 1.0), C(0.95, 0.4, 0.8), C(0.1, 0.02, 0.2), C(0.1, 0.02, 0.2) } },
        },
    },
    digital_camo = {
        brightness = 1, name = "Digital Camo", label = "Woodland", pattern = "digicamo", roll = "offset", exact = true, scale = 0.5, rot = 0,
        colors = { C(0.60, 0.54, 0.39), C(0.36, 0.42, 0.24), C(0.35, 0.27, 0.19), C(0.15, 0.15, 0.13) },
        variants = {
            { name = "Desert", chance = 0.14, colors = { C(0.80, 0.72, 0.57), C(0.65, 0.55, 0.40), C(0.49, 0.38, 0.27), C(0.36, 0.28, 0.21) } },
            { name = "UCP", chance = 0.1, colors = { C(0.79, 0.77, 0.68), C(0.61, 0.62, 0.54), C(0.49, 0.51, 0.42), C(0.37, 0.38, 0.32) } },
            { name = "CADPAT", chance = 0.1, colors = { C(0.47, 0.52, 0.35), C(0.30, 0.35, 0.20), C(0.31, 0.27, 0.20), C(0.15, 0.15, 0.12) } },
            { name = "Urban", chance = 0.08, colors = { C(0.71, 0.71, 0.69), C(0.54, 0.54, 0.53), C(0.37, 0.37, 0.36), C(0.18, 0.18, 0.18) } },
            { name = "Arctic", chance = 0.07, colors = { C(0.93, 0.93, 0.94), C(0.79, 0.80, 0.82), C(0.64, 0.66, 0.69), C(0.43, 0.45, 0.48) } },
            { name = "Sunset", chance = 0.05, colors = { C(0.96, 0.76, 0.47), C(0.92, 0.44, 0.24), C(0.72, 0.20, 0.35), C(0.29, 0.10, 0.30) } },
            { name = "Candy", chance = 0.05, colors = { C(0.97, 0.84, 0.90), C(0.72, 0.91, 0.83), C(0.79, 0.71, 0.95), C(0.95, 0.56, 0.72) } },
            { name = "Inferno", chance = 0.04, colors = { C(0.95, 0.76, 0.31), C(0.89, 0.44, 0.11), C(0.70, 0.13, 0.11), C(0.17, 0.05, 0.04) } },
            { name = "Ocean", chance = 0.04, colors = { C(0.60, 0.82, 0.83), C(0.23, 0.56, 0.65), C(0.12, 0.31, 0.47), C(0.05, 0.11, 0.16) } },
            { name = "Hazard", chance = 0.04, colors = { C(0.95, 0.82, 0.14), C(0.17, 0.17, 0.17), C(0.54, 0.54, 0.54), C(0.94, 0.50, 0.07) } },
            { name = "Royal", chance = 0.03, colors = { C(0.89, 0.76, 0.42), C(0.42, 0.18, 0.63), C(0.24, 0.10, 0.43), C(0.09, 0.04, 0.17) } },
            { name = "Mint Chip", chance = 0.03, colors = { C(0.75, 0.94, 0.85), C(0.50, 0.82, 0.68), C(0.35, 0.24, 0.17), C(0.18, 0.12, 0.09) } },
            { name = "Black Ops", chance = 0.03, colors = { C(0.23, 0.23, 0.22), C(0.16, 0.17, 0.16), C(0.11, 0.12, 0.11), C(0.07, 0.07, 0.07) } },
        },
    },
    hex_grid = {
        brightness = 1, name = "Hex Grid", label = "Cyber", pattern = "hexgrid", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(0.04, 0.05, 0.08), C(0.05, 0.75, 0.95), C(0.95, 0.25, 0.6), C(0.2, 0.9, 1.0) },
        variants = {
            { name = "Toxic", chance = 0.2, colors = { C(0.04, 0.06, 0.03), C(0.4, 1.0, 0.1), C(1.0, 0.9, 0.1), C(0.5, 1.0, 0.3) } },
            { name = "Inferno", chance = 0.2, colors = { C(0.06, 0.03, 0.02), C(1.0, 0.4, 0.05), C(1.0, 0.85, 0.2), C(1.0, 0.3, 0.1) } },
            { name = "Gold Hive", chance = 0.04, colors = { C(0.06, 0.05, 0.03), C(1.0, 0.75, 0.2), C(1.0, 0.95, 0.6), C(1.0, 0.8, 0.3) } },
        },
    },
    creamy = {
        brightness = 1,
        name = "Creamy", pattern = "triangles", roll = "offset", exact = true, scale = 1, rot = 0,
        colors = { C(0.17, 0.17, 0.18), C(0.93, 0.33, 0.47), C(0.15, 0.70, 0.80), C(0.95, 0.90, 0.82) },
    },
    plasma = {
        brightness = 1,
        name = "Plasma", pattern = "smoke2", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.06, 0.01, 0.16), C(0.55, 0.08, 0.95), C(0.05, 0.85, 1.0), C(0.85, 0.92, 1.0) },
        animate = { fps = 30, drift = 0.22, sway = 0.08, spin = 12, pulse = { speed = 3.2, amount = 0.18 } },
    },
    aurora_drift = {
        brightness = 1,
        name = "Aurora Drift", pattern = "smoke", roll = "offset", exact = true, scale = 0.7, rot = 0,
        colors = { C(0.02, 0.04, 0.10), C(0.10, 0.90, 0.45), C(0.05, 0.60, 0.60), C(0.60, 1.0, 0.70) },
        animate = { fps = 30, drift = 0.03, sway = 0.05, setTime = 6, colorSets = {
            { C(0.02, 0.04, 0.10), C(0.10, 0.90, 0.45), C(0.05, 0.60, 0.60), C(0.60, 1.0, 0.70) },
            { C(0.03, 0.03, 0.12), C(0.50, 0.15, 0.85), C(0.10, 0.80, 0.40), C(0.90, 0.40, 0.80) },
            { C(0.04, 0.02, 0.10), C(0.95, 0.30, 0.60), C(0.45, 0.10, 0.80), C(0.10, 0.80, 0.70) },
        } },
    },
    lava_flow = {
        brightness = 1,
        name = "Lava Flow", label = "Magma", pattern = "dapple", roll = "offset", exact = true, scale = 0.9, rot = 0,
        colors = { C(0.05, 0.02, 0.015), C(0.55, 0.08, 0.01), C(0.95, 0.35, 0.02), C(1.0, 0.75, 0.2) },
        variants = {
            { name = "Blue Fire", chance = 0.08, colors = { C(0.01, 0.02, 0.05), C(0.02, 0.15, 0.6), C(0.05, 0.5, 1.0), C(0.6, 0.95, 1.0) }, fx = { glow = C(0.1, 0.45, 1.0) } },
            { name = "Toxic", chance = 0.08, colors = { C(0.02, 0.04, 0.01), C(0.15, 0.5, 0.02), C(0.45, 0.95, 0.05), C(0.85, 1.0, 0.4) }, fx = { glow = C(0.4, 1.0, 0.1) } },
            { name = "Obsidian", chance = 0.03, colors = { C(0.02, 0.01, 0.03), C(0.35, 0.05, 0.6), C(0.75, 0.2, 0.95), C(1.0, 0.7, 1.0) }, fx = { glow = C(0.7, 0.2, 1.0) } },
        },
        animate = { fps = 30, drift = 0, sway = 0, flow = 0.02, pulse = { speed = 1.6, amount = 0.12 } },
        effect = { kind = "lava", image = MAT .. "cs2_damascus", scale = 0.55, rot = 0, flow = 0.06, glow = C(1.0, 0.35, 0.03), strength = 0.6, bias = 0.3, pulse = 2.4 },
    },
    glitch = {
        brightness = 1,
        name = "Glitch", label = "Synthwave", pattern = "triangles", roll = "offset", exact = true, scale = 1.2, rot = 0,
        colors = { C(0.03, 0.02, 0.06), C(0.95, 0.15, 0.6), C(0.1, 0.85, 1.0), C(0.95, 0.95, 1.0) },
        variants = {
            { name = "Matrix", chance = 0.15, colors = { C(0.01, 0.03, 0.01), C(0.1, 0.8, 0.2), C(0.02, 0.4, 0.08), C(0.7, 1.0, 0.7) }, fx = { splitA = C(0.2, 1.0, 0.3), splitB = C(0.9, 1.0, 0.9) } },
            { name = "Vaporwave", chance = 0.15, colors = { C(0.08, 0.03, 0.12), C(1.0, 0.55, 0.8), C(0.55, 0.4, 1.0), C(0.4, 0.95, 0.95) } },
            { name = "Corrupted", chance = 0.03, colors = { C(0.02, 0.0, 0.0), C(0.9, 0.05, 0.05), C(0.3, 0.0, 0.0), C(1.0, 0.9, 0.9) }, fx = { splitA = C(1.0, 0.0, 0.0), splitB = C(1.0, 1.0, 1.0) } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "glitch", period = 2.6, burst = 0.5, steps = 15, slices = 7, shift = 70, split = 12, blocks = 6, ghost = 90, splitA = C(1.0, 0.1, 0.45), splitB = C(0.1, 0.9, 1.0) },
    },
    energy_sweep = {
        brightness = 1,
        name = "Energy Sweep", label = "Arc", pattern = "smoke2", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.02, 0.025, 0.04), C(0.06, 0.09, 0.14), C(0.04, 0.06, 0.1), C(0.1, 0.16, 0.24) },
        variants = {
            { name = "Arc", chance = 0.18, fx = { color = C(0.1, 0.8, 1.0) } },
            { name = "Crimson", chance = 0.1, fx = { color = C(1.0, 0.12, 0.08) } },
            { name = "Toxic", chance = 0.1, fx = { color = C(0.35, 1.0, 0.1) } },
            { name = "Violet", chance = 0.1, fx = { color = C(0.6, 0.2, 1.0) } },
            { name = "Sunset", chance = 0.1, fx = { color = C(1.0, 0.45, 0.05) } },
            { name = "Ice", chance = 0.08, fx = { color = C(0.6, 0.9, 1.0) } },
            { name = "Rose", chance = 0.08, fx = { color = C(1.0, 0.3, 0.7) } },
            { name = "Gold", chance = 0.06, fx = { color = C(1.0, 0.72, 0.15) } },
            { name = "Plasma Core", chance = 0.05, fx = { gradient = { C(0.1, 0.35, 1.0), C(0.6, 0.1, 1.0) } } },
            { name = "Fire & Ice", chance = 0.04, fx = { gradient = { C(1.0, 0.1, 0.05), C(1.0, 1.0, 1.0), C(0.1, 0.35, 1.0) } } },
            { name = "Venom", chance = 0.04, fx = { gradient = { C(1.0, 0.95, 0.1), C(0.2, 1.0, 0.1) } } },
            { name = "Spectrum", chance = 0.04, fx = { cycle = { C(0.1, 0.8, 1.0), C(1.0, 0.12, 0.08), C(0.35, 1.0, 0.1), C(0.6, 0.2, 1.0), C(1.0, 0.72, 0.15) } } },
            { name = "Prism", chance = 0.03, fx = { prism = true } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "sweep", period = 3.0, travel = 0.4, width = 0.09, trail = 0.3, color = C(0.1, 0.8, 1.0), core = C(1.0, 1.0, 1.0), glow = 0.85 },
    },
    holo_foil = {
        brightness = 1, finish = "holo",
        name = "Holographic", label = "Diamond Glitter", pattern = "smoke2", roll = "offset", exact = true, scale = 0.7, rot = 0,
        colors = { C(0.62, 0.64, 0.68), C(0.78, 0.8, 0.84), C(0.5, 0.52, 0.56), C(0.92, 0.93, 0.96) },
        variants = {
            { name = "Gold Glitter", chance = 0.18, fx = { glitter = C(1.0, 0.8, 0.35) } },
            { name = "Rose Glitter", chance = 0.15, fx = { glitter = C(1.0, 0.55, 0.75) } },
            { name = "Ice Glitter", chance = 0.15, fx = { glitter = C(0.6, 0.85, 1.0) } },
            { name = "Emerald Glitter", chance = 0.1, fx = { glitter = C(0.4, 1.0, 0.6) } },
            { name = "Rainbow Glitter", chance = 0.05, fx = { glitterRainbow = true } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "holo", yawSpan = 120, pitchSpan = 70, drift = 0.02, angle = 35, bandWidth = 600, strength = 0.6, sparkles = 250, twinkle = 2.5, sparkleShow = 0.5, glitter = C(1.0, 1.0, 1.0) },
    },
    frost_creep = {
        brightness = 1,
        name = "Frost Creep", label = "Glacier", pattern = "smoke", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.2, 0.24, 0.3), C(0.3, 0.36, 0.45), C(0.15, 0.18, 0.24), C(0.45, 0.55, 0.65) },
        variants = {
            { name = "Arctic", chance = 0.18, fx = { tint = C(0.93, 0.95, 1.0), crystal = C(1.0, 1.0, 1.0) } },
            { name = "Shatter", chance = 0.12, fx = { shatter = true, melt = 1.2 } },
            { name = "Flash Freeze", chance = 0.1, fx = { tint = C(0.55, 0.85, 1.0), crystal = C(0.8, 1.0, 1.0), grow = 0.35, hold = 4 } },
            { name = "Permafrost", chance = 0.07, fx = { permanent = true, tint = C(0.85, 0.92, 1.0) } },
            { name = "Black Ice", chance = 0.05, colors = { C(0.03, 0.035, 0.05), C(0.06, 0.07, 0.1), C(0.02, 0.025, 0.04), C(0.12, 0.14, 0.2) }, fx = { tint = C(0.12, 0.14, 0.2), crystal = C(0.6, 0.75, 1.0) } },
            { name = "Golden Frost", chance = 0.04, fx = { tint = C(1.0, 0.85, 0.5), crystal = C(1.0, 0.95, 0.7) } },
            { name = "Blood Frost", chance = 0.04, colors = { C(0.08, 0.01, 0.015), C(0.18, 0.02, 0.03), C(0.05, 0.005, 0.01), C(0.3, 0.04, 0.05) }, fx = { tint = C(0.45, 0.03, 0.05), crystal = C(0.9, 0.2, 0.25) } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "frost", rest = 1.5, grow = 4, hold = 2, melt = 1.5, cover = 150, crystals = 170, tint = C(0.75, 0.88, 1.0), crystal = C(0.85, 0.95, 1.0) },
    },
    electric_arc = {
        brightness = 1,
        name = "Electric Arc", label = "Blue Arc", pattern = "smoke2", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.04, 0.045, 0.06), C(0.1, 0.12, 0.16), C(0.06, 0.07, 0.1), C(0.18, 0.22, 0.3) },
        variants = {
            { name = "Yellow Volt", chance = 0.14, fx = { color = C(1.0, 0.9, 0.2) } },
            { name = "Red Surge", chance = 0.12, fx = { color = C(1.0, 0.2, 0.15) } },
            { name = "Tesla Coil", chance = 0.12, fx = { tesla = true, bolts = 5, color = C(0.55, 0.75, 1.0) } },
            { name = "Overcharged", chance = 0.08, fx = { bolts = 7, bigEvery = 0.8, color = C(0.5, 0.85, 1.0) } },
            { name = "White Lightning", chance = 0.04, fx = { color = C(0.95, 0.95, 1.0) } },
            { name = "Rainbow Storm", chance = 0.03, fx = { rainbow = true } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "arc", bolts = 3, life = 0.9, segs = 12, jag = 0.22, wiggle = 14, bigEvery = 2.2, bigLife = 0.45, bigSpan = 0.7, bigThick = 2.5, branches = 2, color = C(0.35, 0.7, 1.0), core = C(1.0, 1.0, 1.0) },
    },
    galaxy = {
        brightness = 1,
        name = "Galaxy", label = "Nebula", pattern = "smoke2", roll = "offset", exact = true, scale = 0.6, rot = 0,
        colors = { C(0.01, 0.01, 0.04), C(0.25, 0.05, 0.45), C(0.05, 0.2, 0.55), C(0.7, 0.3, 0.8) },
        variants = {
            { name = "Andromeda", chance = 0.15, colors = { C(0.01, 0.015, 0.03), C(0.55, 0.1, 0.4), C(0.05, 0.45, 0.5), C(0.85, 0.6, 0.9) } },
            { name = "Supernova", chance = 0.12, colors = { C(0.02, 0.005, 0.005), C(0.6, 0.08, 0.05), C(0.85, 0.35, 0.05), C(1.0, 0.85, 0.4) }, fx = { star = C(1.0, 0.95, 0.8) } },
            { name = "Meteor Shower", chance = 0.1, fx = { shoot = 1.2 } },
            { name = "Constellation", chance = 0.1, colors = { C(0.005, 0.01, 0.025), C(0.03, 0.06, 0.15), C(0.02, 0.04, 0.1), C(0.08, 0.12, 0.25) }, fx = { constellation = true } },
            { name = "Cosmic Dust", chance = 0.07, colors = { C(0.02, 0.015, 0.01), C(0.4, 0.25, 0.1), C(0.6, 0.45, 0.2), C(0.95, 0.85, 0.6) }, fx = { star = C(1.0, 0.95, 0.85) } },
            { name = "Void", chance = 0.04, colors = { C(0.005, 0.005, 0.008), C(0.03, 0.03, 0.04), C(0.06, 0.06, 0.08), C(0.12, 0.12, 0.15) } },
            { name = "Black Hole", chance = 0.03, colors = { C(0.0, 0.0, 0.0), C(0.02, 0.01, 0.005), C(0.6, 0.25, 0.05), C(1.0, 0.7, 0.3) }, fx = { star = C(1.0, 0.85, 0.6) } },
        },
        animate = { fps = 30, drift = 0.008, sway = 0.02 },
        effect = { kind = "galaxy", starsMin = 120, starsMax = 240, big = 14, twinkle = 1, shoot = 12, star = C(0.9, 0.95, 1.0) },
    },
    ripple = {
        brightness = 1,
        name = "Ripple", label = "Sonar", pattern = "smoke", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.02, 0.06, 0.08), C(0.04, 0.12, 0.15), C(0.02, 0.08, 0.1), C(0.08, 0.2, 0.24) },
        variants = {
            { name = "Heartbeat", chance = 0.14, fx = { color = C(1.0, 0.15, 0.2), period = 1.2, beats = { 0, 0.22 } } },
            { name = "Raindrop", chance = 0.12, fx = { rain = 0.14, period = 0.35, beats = { 0, 0.17 }, life = 1.1, color = C(0.6, 0.85, 1.0) } },
            { name = "Gold", chance = 0.1, fx = { color = C(1.0, 0.75, 0.2) } },
            { name = "Deep Sea", chance = 0.1, colors = { C(0.005, 0.015, 0.04), C(0.01, 0.04, 0.1), C(0.005, 0.02, 0.06), C(0.03, 0.08, 0.18) }, fx = { color = C(0.15, 0.4, 1.0) } },
            { name = "Shockwave", chance = 0.04, fx = { color = C(1.0, 1.0, 1.0), period = 2.4 } },
            { name = "Rainbow", chance = 0.03, fx = { rainbow = true } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "ripple", period = 1.8, beats = { 0 }, life = 1.6, sizeMin = 0.45, sizeMax = 1.3, rateMin = 0.5, rateMax = 1.8, segments = 64, width = 8, color = C(0.1, 0.9, 0.85) },
    },
    burn = {
        brightness = 1,
        name = "Burn", label = "Inferno", pattern = "smoke", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.05, 0.04, 0.035), C(0.12, 0.09, 0.07), C(0.08, 0.06, 0.05), C(0.2, 0.14, 0.1) },
        variants = {
            { name = "Blue Flame", chance = 0.14, fx = { heat = C(0.1, 0.4, 1.0), mid = C(0.3, 0.6, 1.0), core = C(0.6, 0.9, 1.0) } },
            { name = "Wildfire", chance = 0.12, fx = { heightMin = 1.6, heightMax = 1.8, speedMul = 1.8, sparks = 30 } },
            { name = "Smolder", chance = 0.1, fx = { heightMin = 0.2, heightMax = 0.3, speedMul = 0.5, sparks = 40, heat = C(1.0, 0.25, 0.03) } },
            { name = "Crimson Blaze", chance = 0.1, fx = { heat = C(0.8, 0.05, 0.02), mid = C(1.0, 0.2, 0.05), core = C(1.0, 0.5, 0.2) } },
            { name = "Solar", chance = 0.08, fx = { heat = C(1.0, 0.7, 0.1), mid = C(1.0, 0.85, 0.3), core = C(1.0, 1.0, 0.8) } },
            { name = "White Phosphor", chance = 0.04, fx = { heat = C(1.0, 0.9, 0.8), mid = C(1.0, 0.95, 0.9), core = C(1.0, 1.0, 1.0) } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "burn", noise = MAT .. "cs2_smoke2_w1", heightMin = 0.55, heightMax = 1.5, speedMul = 1, spread = 1.6, ember = 0.3, sparks = 14, sparkSpeed = 0.35, heat = C(1.0, 0.35, 0.05), mid = C(1.0, 0.6, 0.1), core = C(1.0, 0.9, 0.55),
            layers = {
                { color = "heat", reach = 0.6, scale = 1.6, speed = 0.55, bias = 0.1, gain = 1.3 },
                { color = "mid", reach = 0.42, scale = 1.9, speed = 0.7, bias = 0.18, gain = 1.2 },
                { color = "core", reach = 0.24, scale = 2.3, speed = 0.85, bias = 0.26, gain = 1.4 },
            },
        },
    },
    drip = {
        brightness = 1,
        name = "Drip", label = "Molten Gold", pattern = "smoke", roll = "offset", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.5, 0.52, 0.55), C(0.62, 0.64, 0.68), C(0.42, 0.44, 0.47), C(0.75, 0.77, 0.8) },
        variants = {
            { name = "Blood", chance = 0.16, fx = { color = C(0.55, 0.02, 0.03) } },
            { name = "Rain", chance = 0.12, fx = { color = C(0.75, 0.85, 1.0), drips = 22, speed = 0.55, width = 0.45, trail = 0.3 } },
            { name = "Honey", chance = 0.1, fx = { color = C(0.95, 0.6, 0.08), drips = 5, speed = 0.07, width = 1.8, trail = 0.75 } },
            { name = "Ink", chance = 0.1, fx = { color = C(0.03, 0.03, 0.05) } },
            { name = "Lava", chance = 0.08, fx = { color = C(1.0, 0.3, 0.02) } },
            { name = "Oil Slick", chance = 0.07, fx = { color = C(0.08, 0.06, 0.12), sheen = 2 } },
            { name = "Mercury", chance = 0.05, fx = { color = C(0.85, 0.87, 0.9) } },
        },
        animate = { fps = 30, drift = 0, sway = 0 },
        effect = { kind = "drip", drips = 9, speed = 0.22, trail = 0.45, width = 1, sheen = 1, color = C(1.0, 0.72, 0.15) },
    },
    kintsugi_marble = {
        brightness = 1,
        finish = "gem", metalLayer = 3, stoneShine = 0.8, sparkle = true,
        name = "Kintsugi Marble", label = "Ruby", pattern = "kintsugi", roll = "offset_rotate", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(0.92, 0.05, 0.14) },
        variants = {
            { name = "Emerald", chance = 0.15, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(0.05, 0.85, 0.42) } },
            { name = "Sapphire", chance = 0.14, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(0.15, 0.42, 1.0) } },
            { name = "Amethyst", chance = 0.12, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(0.66, 0.26, 1.0) } },
            { name = "Topaz", chance = 0.1, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(1.0, 0.42, 0.06) } },
            { name = "Aquamarine", chance = 0.1, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(0.35, 0.9, 0.95) } },
            { name = "Gold", chance = 0.06, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(1.0, 0.76, 0.25) } },
            { name = "Diamond", chance = 0.04, colors = { C(0.02, 0.02, 0.022), C(0.93, 0.93, 0.92), C(0.4, 0.4, 0.42), C(0.93, 0.97, 1.0) } },
        },
    },
    agate_marble = {
        brightness = 1,
        finish = "gem", metalLayer = 3, stoneShine = 0.8, sparkle = true,
        name = "Agate Marble", label = "Ruby", pattern = "agate", roll = "offset_rotate", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(0.92, 0.05, 0.14) },
        variants = {
            { name = "Emerald", chance = 0.15, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(0.05, 0.85, 0.42) } },
            { name = "Sapphire", chance = 0.14, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(0.15, 0.42, 1.0) } },
            { name = "Amethyst", chance = 0.12, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(0.66, 0.26, 1.0) } },
            { name = "Topaz", chance = 0.1, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(1.0, 0.42, 0.06) } },
            { name = "Aquamarine", chance = 0.1, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(0.35, 0.9, 0.95) } },
            { name = "Gold", chance = 0.06, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(1.0, 0.76, 0.25) } },
            { name = "Diamond", chance = 0.04, colors = { C(0.03, 0.03, 0.035), C(0.33, 0.38, 0.4), C(0.9, 0.85, 0.75), C(0.93, 0.97, 1.0) } },
        },
    },
    gilded_marble = {
        brightness = 1,
        finish = "gem", metalLayer = 3, stoneShine = 0.8, sparkle = true,
        name = "Gilded Marble", label = "Ruby", pattern = "gilded", roll = "offset_rotate", exact = true, scale = 0.8, rot = 0,
        colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(0.92, 0.05, 0.14) },
        variants = {
            { name = "Emerald", chance = 0.15, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(0.05, 0.85, 0.42) } },
            { name = "Sapphire", chance = 0.14, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(0.15, 0.42, 1.0) } },
            { name = "Amethyst", chance = 0.12, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(0.66, 0.26, 1.0) } },
            { name = "Topaz", chance = 0.1, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(1.0, 0.42, 0.06) } },
            { name = "Aquamarine", chance = 0.1, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(0.35, 0.9, 0.95) } },
            { name = "Gold", chance = 0.06, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(1.0, 0.76, 0.25) } },
            { name = "Diamond", chance = 0.04, colors = { C(0.02, 0.02, 0.025), C(0.45, 0.45, 0.47), C(0.9, 0.9, 0.9), C(0.93, 0.97, 1.0) } },
        },
    },
    dragon_scale = {
        brightness = 1,
        name = "Dragon Scale", label = "Emerald", pattern = "dragonscale", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(0.01, 0.03, 0.02), C(0.06, 0.35, 0.18), C(0.6, 0.9, 0.5), C(0.85, 1.0, 0.7) },
        variants = {
            { name = "Ruby", chance = 0.16, colors = { C(0.04, 0.005, 0.005), C(0.45, 0.05, 0.05), C(1.0, 0.5, 0.3), C(1.0, 0.85, 0.6) } },
            { name = "Sapphire", chance = 0.16, colors = { C(0.005, 0.01, 0.04), C(0.08, 0.2, 0.55), C(0.55, 0.8, 1.0), C(0.9, 0.95, 1.0) } },
            { name = "Obsidian", chance = 0.1, colors = { C(0.01, 0.01, 0.015), C(0.06, 0.05, 0.08), C(0.55, 0.25, 0.85), C(0.8, 0.6, 1.0) } },
            { name = "Frost", chance = 0.08, colors = { C(0.25, 0.3, 0.38), C(0.7, 0.8, 0.9), C(0.95, 0.98, 1.0), C(1.0, 1.0, 1.0) } },
            { name = "Gold", chance = 0.04, colors = { C(0.05, 0.03, 0.005), C(0.55, 0.38, 0.08), C(1.0, 0.85, 0.4), C(1.0, 0.95, 0.75) } },
        },
    },
    carbon_fibre = {
        brightness = 1,
        name = "Carbon Fibre", label = "Classic", pattern = "carbon", roll = "offset", exact = true, scale = 1.5, rot = 0,
        colors = { C(0.015, 0.015, 0.017), C(0.24, 0.24, 0.26), C(0.13, 0.13, 0.14), C(0.13, 0.13, 0.14) },
        variants = {
            { name = "Red Hybrid", chance = 0.15, colors = { C(0.015, 0.015, 0.017), C(0.24, 0.24, 0.26), C(0.13, 0.13, 0.14), C(0.75, 0.05, 0.05) } },
            { name = "Blue Hybrid", chance = 0.15, colors = { C(0.015, 0.015, 0.017), C(0.24, 0.24, 0.26), C(0.13, 0.13, 0.14), C(0.1, 0.35, 0.95) } },
            { name = "Toxic Hybrid", chance = 0.1, colors = { C(0.015, 0.015, 0.017), C(0.24, 0.24, 0.26), C(0.13, 0.13, 0.14), C(0.35, 0.95, 0.15) } },
            { name = "Forged White", chance = 0.08, colors = { C(0.55, 0.55, 0.57), C(0.95, 0.95, 0.96), C(0.78, 0.78, 0.8), C(0.78, 0.78, 0.8) } },
            { name = "Kevlar Gold", chance = 0.04, colors = { C(0.02, 0.018, 0.01), C(0.24, 0.24, 0.26), C(0.13, 0.13, 0.14), C(0.95, 0.72, 0.15) } },
        },
    },
    marblefade = {
        brightness = 0.9,
        name = "Marble Fade", pattern = "smoke2", roll = "offset", exact = true, scale = 0.9, rot = 328, rotJitter = 25,
        colors = { C(0.0, 0.0043, 0.0125), C(0.781, 0.6121, 0.0), C(0.7491, 0.0966, 0.0), C(0.1038, 0.1865, 0.5012) },
        variants = {
            { name = "Fire & Ice", chance = 0.08, colors = { C(0.0, 0.0043, 0.0125), C(0.1038, 0.1865, 0.5012), C(0.7491, 0.0966, 0.0), C(0.1038, 0.1865, 0.5012) } },
            { name = "Fake Fire & Ice", chance = 0.12, colors = { C(0.0, 0.0043, 0.0125), C(0.37, 0.36, 0.3), C(0.7491, 0.0966, 0.0), C(0.1038, 0.1865, 0.5012) } },
            { name = "Red Tip", chance = 0.12, colors = { C(0.0, 0.0043, 0.0125), C(0.7491, 0.0966, 0.0), C(0.781, 0.6121, 0.0), C(0.1038, 0.1865, 0.5012) } },
            { name = "Blue Tip", chance = 0.12, colors = { C(0.0, 0.0043, 0.0125), C(0.1038, 0.1865, 0.5012), C(0.7491, 0.0966, 0.0), C(0.781, 0.6121, 0.0) } },
            { name = "Yellow Tip", chance = 0.11, colors = { C(0.0, 0.0043, 0.0125), C(0.781, 0.6121, 0.0), C(0.1038, 0.1865, 0.5012), C(0.7491, 0.0966, 0.0) } },
        },
        label = "Tricolor",
    },
    gamma_doppler = {
        brightness = 1,
        name = "Gamma Doppler Emerald", label = "Emerald", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { 0, 360 } }, exact = true, scale = 0.9, rot = 0,
        colors = { C(0.04, 0.52, 0.24), C(0.1, 0.24, 0.04), C(0.14, 0.85, 0.6), C(0.02, 0.16, 0.1) },
        unusedPhases = {
            { name = "Phase 1", colors = { C(0.1239, 0.1454, 0.2326), C(0.1871, 0.134, 0.0733), C(0.0278, 0.2554, 0.134), C(0.1239, 0.1454, 0.2326) } },
            { name = "Phase 2", colors = { C(0.0918, 0.1116, 0.1773), C(0.0273, 0.2505, 0.1314), C(0.1438, 0.1749, 0.1042), C(0.0273, 0.2505, 0.16) } },
            { name = "Phase 3", colors = { C(0.0866, 0.1054, 0.1674), C(0.0468, 0.2271, 0.2517), C(0.0738, 0.2564, 0.089), C(0.1358, 0.1651, 0.0983) } },
            { name = "Phase 4", colors = { C(0.0787, 0.0957, 0.1521), C(0.0521, 0.251, 0.2169), C(0.1521, 0.2393, 0.0755), C(0.1234, 0.1499, 0.0893) } },
        },
        unusedRare = { name = "Emerald", chance = 0.03, colors = { C(0.0466, 0.3408, 0.1736), C(0.1249, 0.1524, 0.0889), C(0.0995, 0.1461, 0.1566), C(0.1101, 0.1058, 0.1334) } },
    },

    crimsonweb = {
        brightness = 1, handleFromSkin = true, name = "Crimson Web", pattern = "webs", roll = "offset_rotate", exact = true, scale = 1.5, rot = 0,
        colors = { C(0.4824, 0.1451, 0.1412), C(0.06, 0.05, 0.05), C(0.06, 0.05, 0.05), C(0.06, 0.05, 0.05) },
    },
    damascus = {
        brightness = 1, name = "Damascus Steel", pattern = "damascus", roll = "offset", scale = 0.5, rot = 0,
        gain = { 0.95, 0.97, 1.0 }, add = { 0, 0, 0 },
    },
    slaughter = {
        brightness = 1, name = "Slaughter", pattern = "zebra", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(0.6863, 0.3294, 0.3451), C(0.9569, 0.9922, 0.9922), C(0.5176, 0.2275, 0.251), C(0.5569, 0.7255, 0.8275) },
    },
    tiger = {
        brightness = 1, name = "Tiger Tooth", pattern = "tiger", roll = "offset", exact = true, scale = 2.0, rot = 300,
        colors = { C(0.55, 0.33, 0.08), C(0.55, 0.33, 0.08), C(0.7765, 0.5333, 0.2157), C(0.7765, 0.5333, 0.2157) },
    },
    boreal = {
        brightness = 1, handleFromSkin = true, name = "Boreal Forest", pattern = "camo_wood", roll = "offset",
         exact = true, scale = 1.0, rot = 0,
        colors = { C(0.4706, 0.4784, 0.302), C(0.2196, 0.1961, 0.149), C(0.3686, 0.3412, 0.302), C(0.2353, 0.3686, 0.2784) },
    },
    ddpat = {
        brightness = 1, handleFromSkin = true, name = "Forest DDPAT", pattern = "ddpat", roll = "offset",
         exact = true, scale = 0.7, rot = 0,
        colors = { C(0.4353, 0.3961, 0.3176), C(0.5961, 0.5412, 0.4784), C(0.2706, 0.3333, 0.2431), C(0.2588, 0.2275, 0.1922) },
    },
    bright_water = {
        brightness = 1, handleFromSkin = true, name = "Bright Water", pattern = "camo_wood", roll = "offset",
         exact = true, scale = 1.0, rot = 0,
        colors = { C(0.1373, 0.1765, 0.3608), C(0.4235, 0.4863, 0.502), C(0.2, 0.2941, 0.4431), C(0.1529, 0.1804, 0.2275) },
    },
    freehand = {
        brightness = 1, name = "Freehand", pattern = "stealth", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(0.3725, 0.3725, 0.3725), C(0.4667, 0.4667, 0.4667), C(0.4235, 0.3412, 0.5843), C(0.8275, 0.8235, 0.8235) },
    },
    bluesteel = {
        brightness = 1, wearStyle = "both", name = "Blue Steel", pattern = "watermarked", roll = "offset_rotate", scale = 0.7, rot = 0,
        gain = { 0.30, 0.36, 0.46 }, add = { 0, 0, 0 },
    },
    rustcoat = {
        brightness = 1, wearStyle = "both", name = "Rust Coat", pattern = "steel", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -4, 4 } },
         scale = 1.0, rot = 0,
        gain = { 0.95, 0.92, 0.88 }, add = { 0, 0, 0 },
    },

    night = { baked = true, name = "Night" },
    ultraviolet = { baked = true, name = "Ultraviolet" },
    black_laminate = { baked = true, wearStyle = "both", name = "Black Laminate" },
    lore = { baked = true, name = "Lore" },
    autotronic = { baked = true, wearStyle = "both", name = "Autotronic" },

    doppler_p1 = { brightness = 1, name = "Doppler Phase 1", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.128, 0.1773, 0.3772), C(0.8705, 0.459, 0.0), C(1, 0.0, 0.1534), C(0.213, 0.317, 0.6585) },
        specials = { { name = "Max Pink", chance = 0.03, lean = SPECIAL_PINK }, { name = "Black", chance = 0.03, dark = SPECIAL_PINK } },
        shades = { { name = "Dark", chance = 0.15, tint = SHADE_DARK, amount = 0.35 }, { name = "Pink", chance = 0.15, tint = SHADE_PINK, amount = 0.25 } } },
    doppler_p2 = { brightness = 1, name = "Doppler Phase 2", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.128, 0.1773, 0.3772), C(1, 0.0, 0.1534), C(0.8705, 0.459, 0.0), C(1, 0.0, 0.1534) },
        specials = { { name = "Max Pink", chance = 0.03, lean = SPECIAL_PINK }, { name = "Black", chance = 0.03, dark = SPECIAL_PINK } },
        shades = { { name = "Pink", chance = 0.15, tint = SHADE_PINK, amount = 0.3 }, { name = "Purple", chance = 0.15, tint = SHADE_PURPLE, amount = 0.3 } } },
    doppler_p3 = { brightness = 1, name = "Doppler Phase 3", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.0476, 0.0737, 0.2968), C(0.2768, 0.0998, 1), C(0.0538, 0.3904, 0.3409), C(0.4344, 0.304, 0.1737) },
        specials = { { name = "Max Blue", chance = 0.03, lean = SPECIAL_BLUE }, { name = "Black", chance = 0.03, dark = SPECIAL_BLUE } },
        shades = { { name = "Blue", chance = 0.15, tint = SHADE_BLUE, amount = 0.3 }, { name = "Teal", chance = 0.15, tint = SHADE_TEAL, amount = 0.3 } } },
    doppler_p4 = { brightness = 1, name = "Doppler Phase 4", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.0981, 0.1415, 0.2951), C(0.2228, 0.1358, 1), C(0.0745, 0.2121, 1), C(0.4344, 0.304, 0.1737) },
        specials = { { name = "Max Blue", chance = 0.03, lean = SPECIAL_BLUE }, { name = "Black", chance = 0.03, dark = SPECIAL_BLUE } },
        shades = { { name = "Blue", chance = 0.15, tint = SHADE_BLUE, amount = 0.3 }, { name = "Purple", chance = 0.15, tint = SHADE_PURPLE, amount = 0.25 } } },
    doppler_ruby = { brightness = 1, name = "Doppler Ruby", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { 0, 360 } }, exact = true, scale = 0.9, rot = 0,
        colors = { C(0.6601, 0.0, 0.118), C(0.7425, 0.2475, 0.0), C(0.7358, 0.1976, 0.0), C(0.9415, 0.0, 0.1896) } },
    doppler_sapphire = { brightness = 1, name = "Doppler Sapphire", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { 0, 360 } }, exact = true, scale = 0.9, rot = 0,
        colors = { C(0.1148, 0.0814, 0.5813), C(0.3235, 0.0, 0.5575), C(0.0, 0.4314, 0.5186), C(0.1941, 0.0, 0.6978) } },
    doppler_blackpearl = { brightness = 1, name = "Doppler Black Pearl", pattern = "smoke", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { 0, 360 } }, exact = true, scale = 0.9, rot = 0,
        colors = { C(0.0, 0.1376, 0.2962), C(0.3162, 0.3744, 0.1596), C(0.5125, 0.0589, 0.2632), C(0.189, 0.2217, 0.3746) } },
    gamma_doppler_p1 = { brightness = 1, name = "Gamma Doppler Phase 1", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.2208, 0.3058, 0.6506), C(1, 0.5334, 0.0), C(0.0, 1, 0.4466), C(0.368, 0.493, 1) },
        specials = { { name = "Max Blue", chance = 0.03, lean = SPECIAL_BLUE }, { name = "Black", chance = 0.03, dark = SPECIAL_BLUE } },
        shades = { { name = "Blue", chance = 0.15, tint = SHADE_BLUE, amount = 0.3 }, { name = "Green", chance = 0.15, tint = SHADE_GREEN, amount = 0.25 } } },
    gamma_doppler_p2 = { brightness = 1, name = "Gamma Doppler Phase 2", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.1613, 0.2413, 0.5062), C(0.0, 1, 0.4466), C(0.6524, 0.8658, 0.3791), C(0.0, 1, 0.5743) },
        specials = { { name = "Max Green", chance = 0.03, lean = SPECIAL_GREEN }, { name = "Black", chance = 0.03, dark = SPECIAL_GREEN } },
        shades = { { name = "Green", chance = 0.15, tint = SHADE_GREEN, amount = 0.3 }, { name = "Yellow", chance = 0.15, tint = SHADE_YELLOW, amount = 0.3 } } },
    gamma_doppler_p3 = { brightness = 1, name = "Gamma Doppler Phase 3", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.1613, 0.2413, 0.5062), C(0.0, 0.88, 1), C(0.0904, 1, 0.1676), C(0.6524, 0.8658, 0.3791) },
        specials = { { name = "Max Green", chance = 0.03, lean = SPECIAL_GREEN }, { name = "Black", chance = 0.03, dark = SPECIAL_GREEN } },
        shades = { { name = "Cyan", chance = 0.15, tint = SHADE_CYAN, amount = 0.3 }, { name = "Green", chance = 0.15, tint = SHADE_GREEN, amount = 0.3 } } },
    gamma_doppler_p4 = { brightness = 1, name = "Gamma Doppler Phase 4", pattern = "smoke2", roll = "cs2", cs2 = { ox = { 0, 1 }, oy = { 0, 1 }, rot = { -30, -90 } }, slide = "blade", exact = true, scale = 0.9, rot = 310,
        colors = { C(0.1613, 0.2413, 0.5062), C(0.0, 1, 0.8686), C(0.524, 1, 0.0963), C(0.6524, 0.8658, 0.3791) },
        specials = { { name = "Max Cyan", chance = 0.03, lean = SPECIAL_CYAN }, { name = "Black", chance = 0.03, dark = SPECIAL_CYAN } },
        shades = { { name = "Cyan", chance = 0.15, tint = SHADE_CYAN, amount = 0.3 }, { name = "Yellow", chance = 0.15, tint = SHADE_YELLOW, amount = 0.25 } } },
    stained = { brightness = 1, wearStyle = "both", name = "Stained", pattern = "forced", roll = "offset_rotate", scale = 0.3, rot = 0,
        gain = { 0.8, 0.8, 0.82 }, add = { 0, 0, 0 } },
    scorched = { brightness = 1, paintHandle = true, name = "Scorched", pattern = "dapple", roll = "offset_rotate", exact = true, scale = 0.45, rot = 0,
        colors = { C(0.631, 0.580, 0.537), C(0.541, 0.467, 0.388), C(0.314, 0.314, 0.337), C(0.298, 0.294, 0.306) } },
    safari_mesh = { brightness = 1, paintHandle = true, name = "Safari Mesh", pattern = "chainlink", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(0.427, 0.412, 0.329), C(0.0745, 0.0784, 0.0824), C(0.302, 0.314, 0.263), C(0.286, 0.278, 0.220) } },
    doppler = { name = "Doppler", pick = {
        { skin = "doppler_p1", label = "Phase 1", chance = 0.235 },
        { skin = "doppler_p2", label = "Phase 2", chance = 0.235 },
        { skin = "doppler_p3", label = "Phase 3", chance = 0.235 },
        { skin = "doppler_p4", label = "Phase 4", chance = 0.235 },
        { skin = "doppler_ruby", label = "Ruby", chance = 0.025 },
        { skin = "doppler_sapphire", label = "Sapphire", chance = 0.025 },
        { skin = "doppler_blackpearl", label = "Black Pearl", chance = 0.01 },
    } },
    gamma_doppler_pick = { name = "Gamma Doppler", pick = {
        { skin = "gamma_doppler_p1", label = "Phase 1", chance = 0.24 },
        { skin = "gamma_doppler_p2", label = "Phase 2", chance = 0.24 },
        { skin = "gamma_doppler_p3", label = "Phase 3", chance = 0.24 },
        { skin = "gamma_doppler_p4", label = "Phase 4", chance = 0.24 },
        { skin = "gamma_doppler", label = "Emerald", chance = 0.04 },
    } },
    nightstripe = { brightness = 1, paintHandle = true, name = "Night Stripe", pattern = "tape", roll = "offset_rotate", exact = true, scale = 0.9, rot = 0,
        colors = { C(0.196, 0.243, 0.282), C(0.102, 0.129, 0.149), C(0.180, 0.224, 0.255), C(0.141, 0.141, 0.141) } },
    ultraviolet_paint = { brightness = 1, paintHandle = true, name = "Ultraviolet", pattern = "tape", roll = "offset", exact = true, scale = 1.0, rot = 0,
        colors = { C(0.243, 0.247, 0.255), C(0.243, 0.247, 0.255), C(0.243, 0.247, 0.255), C(0.243, 0.247, 0.255) },
        handleColor = C(0.341, 0.196, 0.439) },
    urban_masked = { brightness = 1, paintHandle = true, name = "Urban Masked", pattern = "tape", roll = "offset_rotate", exact = true, scale = 0.75, rot = 0,
        colors = { C(0.231, 0.231, 0.231), C(0.314, 0.314, 0.314), C(0.549, 0.549, 0.549), C(0.706, 0.706, 0.706) } },
}

P.Knives = {
    bayonet = {
        texture = "models/csgo_knife/knife_bayonet",
        layer = MAT .. "knife_bayonet_layer",
        viewCrop = { 0, 0, 1, 0.36 },
        handleMask = MAT .. "knife_bayonet_handle",
        wear = MAT .. "knife_bayonet_wear",
        ao = MAT .. "knife_bayonet_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_bayonet_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_bayonet_grid",
        size = 1024,
        centre = { 546.7, 183.1 },
        fadeDir = { -0.9936, -0.1132 }, fadeMid = { 499.0, 177.7 }, fadeLen = 966.1,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/bayonet_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_bayonet_fade = { skin = "fade", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_case = { skin = "case", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler = { skin = "doppler", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_bayonet_crimsonweb", fallbackSeed = 0 },
            csgo_bayonet_damascus = { skin = "damascus", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_tiger = { skin = "tiger", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_boreal = { skin = "boreal", material = "models/csgo_knife/knife_bayonet_boreal", fallbackSeed = 0 },
            csgo_bayonet_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_bayonet_ddpat", fallbackSeed = 0 },
            csgo_bayonet_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_bayonet_bright_water", fallbackSeed = 0 },
            csgo_bayonet_freehand = { skin = "freehand", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_night = { skin = "night", material = "models/csgo_knife/knife_bayonet_night" },
            csgo_bayonet_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_bayonet_ultraviolet" },
            csgo_bayonet_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_bayonet_black_laminate" },
            csgo_bayonet_lore = { skin = "lore", material = "models/csgo_knife/knife_bayonet_lore" },
            csgo_bayonet_autotronic = { skin = "autotronic", material = "models/csgo_knife/knife_bayonet_autotronic" },
            csgo_bayonet_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_stained = { skin = "stained", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_scorched = { skin = "scorched", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
            csgo_bayonet_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_bayonet", vmt = "painted", fallbackSeed = 0 },
        },
    },
    m9 = {
        texture = "models/csgo_knife/knife_m9_bay",
        layer = MAT .. "knife_m9_layer",
        viewCrop = { 0.571, 0.119, 0.997, 0.919 },
        handleMask = MAT .. "knife_m9_handle",
        wear = MAT .. "knife_m9_wear",
        ao = MAT .. "knife_m9_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_m9_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_m9_grid",
        size = 1024,
        centre = { 817.6, 531.9 },
        fadeDir = { -0.0184, -0.9998 }, fadeMid = { 817.6, 529.9 }, fadeLen = 782.1,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/m9_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_m9_autotronic = { skin = "autotronic", material = "models/csgo_knife/knife_m9_autotronic" },
            csgo_m9_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_m9_black_laminate" },
            csgo_m9_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_boreal = { skin = "boreal", material = "models/csgo_knife/knife_m9_boreal", fallbackSeed = 0 },
            csgo_m9_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_m9_bright_water", fallbackSeed = 0 },
            csgo_m9_case = { skin = "case", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_m9_crimsonweb", fallbackSeed = 0 },
            csgo_m9_damascus = { skin = "damascus", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_m9_ddpat", fallbackSeed = 0 },
            csgo_m9_fade = { skin = "fade", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_freehand = { skin = "freehand", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_lore = { skin = "lore", material = "models/csgo_knife/knife_m9_lore" },
            csgo_m9_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_night = { skin = "night", material = "models/csgo_knife/knife_m9_night" },
            csgo_m9_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_tiger = { skin = "tiger", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_m9_ultraviolet" },
            csgo_m9_doppler = { skin = "doppler", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_stained = { skin = "stained", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_scorched = { skin = "scorched", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
            csgo_m9_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_m9_bay", vmt = "painted", fallbackSeed = 0 },
        },
    },
    karambit = {
        wearScale = 1.45,
        texture = "models/csgo_knife/karam",
        layer = MAT .. "knife_karambit_layer",
        viewCrop = { 0.035, 0.082, 0.997, 0.981 },
        handleMask = MAT .. "knife_karambit_handle",
        wear = MAT .. "knife_karambit_wear",
        gloss = "models/csgo_knife/knife_karambit_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_karambit_grid",
        size = 1024,
        centre = { 677.9, 423.3 },
        fadeDir = { 0.8071, -0.5904 }, fadeMid = { 693.5, 411.8 }, fadeLen = 827.9,
        patRot = 180,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/karambit_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_karambit_autotronic = { skin = "autotronic", material = "models/csgo_knife/karam_autotronic" },
            csgo_karambit_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/karam_black_laminate" },
            csgo_karambit_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_boreal = { skin = "boreal", material = "models/csgo_knife/karam_boreal", fallbackSeed = 0 },
            csgo_karambit_bright_water = { skin = "bright_water", material = "models/csgo_knife/karam_bright_water", fallbackSeed = 0 },
            csgo_karambit_case = { skin = "case", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/karam_crimsonweb", fallbackSeed = 0 },
            csgo_karambit_damascus = { skin = "damascus", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_ddpat = { skin = "ddpat", material = "models/csgo_knife/karam_ddpat", fallbackSeed = 0 },
            csgo_karambit_fade = { skin = "fade", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_freehand = { skin = "freehand", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_lore = { skin = "lore", material = "models/csgo_knife/karam_lore" },
            csgo_karambit_marblefade = { skin = "marblefade", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_night = { skin = "night", material = "models/csgo_knife/karam_night" },
            csgo_karambit_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_slaughter = { skin = "slaughter", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_tiger = { skin = "tiger", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/karam_ultraviolet" },
            csgo_karambit_doppler = { skin = "doppler", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_creamy = { skin = "creamy", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_stained = { skin = "stained", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_scorched = { skin = "scorched", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
            csgo_karambit_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/karam", vmt = "painted", fallbackSeed = 0 },
        },
    },
    butterfly = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_butterfly",
        layer = MAT .. "knife_butterfly_layer",
        viewCrop = { 0.003, 0.003, 0.328, 0.997 },
        handleMask = MAT .. "knife_butterfly_handle",
        wear = MAT .. "knife_butterfly_wear",
        ao = MAT .. "knife_butterfly_cs2ao",
        gloss = "models/csgo_knife/knife_butterfly_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_butterfly_grid",
        size = 1024,
        centre = { 199.4, 539.0 },
        fadeDir = { 0.347, -0.9379 }, fadeMid = { 209.1, 512.7 }, fadeLen = 937.0,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/butterfly_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_butterfly_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_boreal = { skin = "boreal", material = "models/csgo_knife/knife_butterfly_boreal", fallbackSeed = 0 },
            csgo_butterfly_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_butterfly_bright_water", fallbackSeed = 0 },
            csgo_butterfly_case = { skin = "case", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_butterfly_crimsonweb", fallbackSeed = 0 },
            csgo_butterfly_damascus = { skin = "damascus", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_butterfly_ddpat", fallbackSeed = 0 },
            csgo_butterfly_fade = { skin = "fade", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_freehand = { skin = "freehand", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_night = { skin = "night", material = "models/csgo_knife/knife_butterfly_night" },
            csgo_butterfly_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_tiger = { skin = "tiger", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_butterfly_ultraviolet" },
            csgo_butterfly_doppler = { skin = "doppler", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_stained = { skin = "stained", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_butterfly", skinTexture = MAT .. "knife_butterfly_black_laminate" },
            csgo_butterfly_scorched = { skin = "scorched", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
            csgo_butterfly_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_butterfly", vmt = "painted", fallbackSeed = 0 },
        },
    },
    flip = {
        texture = "models/csgo_knife/knife_flip",
        layer = MAT .. "knife_flip_layer",
        viewCrop = { 0.094, 0.003, 0.997, 0.554 },
        handleMask = MAT .. "knife_flip_handle",
        wear = MAT .. "knife_flip_wear",
        ao = MAT .. "knife_flip_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_flip_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_flip_grid",
        size = 1024,
        centre = { 609.5, 257.1 },
        fadeDir = { -0.9997, -0.0237 }, fadeMid = { 568.5, 256.2 }, fadeLen = 887.2,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/flip_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_flip_autotronic = { skin = "autotronic", material = "models/csgo_knife/knife_flip_autotronic" },
            csgo_flip_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_flip_black_laminate" },
            csgo_flip_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_boreal = { skin = "boreal", material = "models/csgo_knife/knife_flip_boreal", fallbackSeed = 0 },
            csgo_flip_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_flip_bright_water", fallbackSeed = 0 },
            csgo_flip_case = { skin = "case", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_flip_crimsonweb", fallbackSeed = 0 },
            csgo_flip_damascus = { skin = "damascus", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_flip_ddpat", fallbackSeed = 0 },
            csgo_flip_fade = { skin = "fade", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_freehand = { skin = "freehand", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_lore = { skin = "lore", material = "models/csgo_knife/knife_flip_lore" },
            csgo_flip_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_night = { skin = "night", material = "models/csgo_knife/knife_flip_night" },
            csgo_flip_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_tiger = { skin = "tiger", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_flip_ultraviolet" },
            csgo_flip_doppler = { skin = "doppler", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_stained = { skin = "stained", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_scorched = { skin = "scorched", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
            csgo_flip_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_flip", vmt = "painted", fallbackSeed = 0 },
        },
    },
    gut = {
        texture = "models/csgo_knife/knife_gut",
        layer = MAT .. "knife_gut_layer",
        viewCrop = { 0.003, 0.343, 0.902, 0.983 },
        handleMask = MAT .. "knife_gut_handle",
        wear = MAT .. "knife_gut_wear",
        ao = MAT .. "knife_gut_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_gut_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_gut_grid",
        size = 1024,
        centre = { 489.8, 934.1 },
        fadeDir = { -0.8856, -0.4645 }, fadeMid = { 492.5, 935.5 }, fadeLen = 818.1,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/gut_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_gut_autotronic = { skin = "autotronic", material = "models/csgo_knife/knife_gut_autotronic" },
            csgo_gut_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_gut_black_laminate" },
            csgo_gut_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_boreal = { skin = "boreal", material = "models/csgo_knife/knife_gut_boreal", fallbackSeed = 0 },
            csgo_gut_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_gut_bright_water", fallbackSeed = 0 },
            csgo_gut_case = { skin = "case", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_gut_crimsonweb", fallbackSeed = 0 },
            csgo_gut_damascus = { skin = "damascus", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_gut_ddpat", fallbackSeed = 0 },
            csgo_gut_fade = { skin = "fade", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_freehand = { skin = "freehand", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_lore = { skin = "lore", material = "models/csgo_knife/knife_gut_lore" },
            csgo_gut_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_night = { skin = "night", material = "models/csgo_knife/knife_gut_night" },
            csgo_gut_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_tiger = { skin = "tiger", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_gut_ultraviolet" },
            csgo_gut_doppler = { skin = "doppler", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_stained = { skin = "stained", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_scorched = { skin = "scorched", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
            csgo_gut_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_gut", vmt = "painted", fallbackSeed = 0 },
        },
    },
    falchion = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_falchion_advanced",
        layer = MAT .. "knife_falchion_layer",
        viewCrop = { 0.026, 0.133, 0.882, 0.996 },
        handleMask = MAT .. "knife_falchion_handle",
        wear = MAT .. "knife_falchion_wear",
        ao = MAT .. "knife_falchion_cs2ao",
        gloss = "models/csgo_knife/knife_falchion_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_falchion_grid",
        size = 1024,
        centre = { 387.7, 583.1 },
        fadeDir = { -0.0072, -1.0 }, fadeMid = { 387.5, 555.6 }, fadeLen = 800.2,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/falchion_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_falchion_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_boreal = { skin = "boreal", material = "models/csgo_knife/knife_falchion_boreal", fallbackSeed = 0 },
            csgo_falchion_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_falchion_bright_water", fallbackSeed = 0 },
            csgo_falchion_case = { skin = "case", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_falchion_crimsonwebs", fallbackSeed = 0 },
            csgo_falchion_damascus = { skin = "damascus", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_falchion_ddpat", fallbackSeed = 0 },
            csgo_falchion_fade = { skin = "fade", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_freehand = { skin = "freehand", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_night = { skin = "night", material = "models/csgo_knife/knife_falchion_night" },
            csgo_falchion_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_tiger = { skin = "tiger", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_falchion_ultraviolet" },
            csgo_falchion_doppler = { skin = "doppler", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_stained = { skin = "stained", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_falchion_advanced", skinTexture = MAT .. "knife_falchion_black_laminate" },
            csgo_falchion_scorched = { skin = "scorched", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
            csgo_falchion_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_falchion_advanced", vmt = "painted", fallbackSeed = 0 },
        },
    },
    huntsman = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_tactical",
        layer = MAT .. "knife_huntsman_layer",
        viewCrop = { 0.003, 0.003, 0.537, 0.997 },
        handleMask = MAT .. "knife_huntsman_handle",
        wear = MAT .. "knife_huntsman_wear",
        ao = MAT .. "knife_huntsman_cs2ao",
        gloss = "models/csgo_knife/knife_huntsman_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_huntsman_grid",
        size = 1024,
        centre = { 230.2, 546.9 },
        fadeDir = { 0.1301, -0.9915 }, fadeMid = { 250, 470 }, fadeLen = 900,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/huntsman_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_huntsman_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_boreal = { skin = "boreal", material = "models/csgo_knife/knife_tactical_boreal", fallbackSeed = 0 },
            csgo_huntsman_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_tactical_bright_water", fallbackSeed = 0 },
            csgo_huntsman_case = { skin = "case", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_tactical_crimsonweb", fallbackSeed = 0 },
            csgo_huntsman_damascus = { skin = "damascus", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_tactical_ddpat", fallbackSeed = 0 },
            csgo_huntsman_fade = { skin = "fade", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_freehand = { skin = "freehand", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_night = { skin = "night", material = "models/csgo_knife/knife_tactical_night" },
            csgo_huntsman_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_tiger = { skin = "tiger", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_tactical_ultraviolet" },
            csgo_huntsman_doppler = { skin = "doppler", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_stained = { skin = "stained", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_tactical", skinTexture = MAT .. "knife_huntsman_black_laminate" },
            csgo_huntsman_scorched = { skin = "scorched", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
            csgo_huntsman_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_tactical", vmt = "painted", fallbackSeed = 0 },
        },
    },
    bowie = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_survival_bowie",
        layer = MAT .. "knife_bowie_layer",
        viewCrop = { 0.019, 0.011, 0.997, 0.997 },
        handleMask = MAT .. "knife_bowie_handle",
        wear = MAT .. "knife_bowie_wear",
        ao = MAT .. "knife_bowie_cs2ao",
        gloss = "models/csgo_knife/knife_bowie_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_bowie_grid",
        size = 1024,
        centre = { 454.1, 554.4 },
        fadeDir = { 0.2057, -0.9786 }, fadeMid = { 471.6, 471.0 }, fadeLen = 1041.6,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/bowie_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_bowie_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_boreal = { skin = "boreal", material = "models/csgo_knife/knife_survival_boreal", fallbackSeed = 0 },
            csgo_bowie_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_survival_bright_water", fallbackSeed = 0 },
            csgo_bowie_case = { skin = "case", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_survival_webs", fallbackSeed = 0 },
            csgo_bowie_damascus = { skin = "damascus", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_survival_ddpat", fallbackSeed = 0 },
            csgo_bowie_fade = { skin = "fade", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_freehand = { skin = "freehand", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_night = { skin = "night", material = "models/csgo_knife/knife_survival_night" },
            csgo_bowie_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_tiger = { skin = "tiger", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_survival_ultraviolet" },
            csgo_bowie_doppler = { skin = "doppler", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_stained = { skin = "stained", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_survival_bowie", skinTexture = MAT .. "knife_bowie_black_laminate" },
            csgo_bowie_scorched = { skin = "scorched", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
            csgo_bowie_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_survival_bowie", vmt = "painted", fallbackSeed = 0 },
        },
    },
    daggers = {
        texture = "models/csgo_knife/knife_push",
        layer = MAT .. "knife_daggers_layer",
        viewCrop = { 0.003, 0.003, 0.997, 0.997 },
        handleMask = MAT .. "knife_daggers_handle",
        wear = MAT .. "knife_daggers_wear",
        ao = MAT .. "knife_daggers_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_daggers_gloss",
        envmapScale = 0,
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_daggers_grid",
        size = 1024,
        hydro = { layer = MAT .. "knife_daggers_hydro_layer", handleMask = MAT .. "knife_daggers_hydro_handle" },
        solidHandle = {
            fade = C(0.8, 0.418, 0.571),
            doppler_p1 = C(0.8, 0.402, 0.486),
            doppler_p3 = C(0.188, 0.53, 0.48),
            doppler_p4 = C(0.326, 0.436, 0.8),
            gamma_doppler = C(0.364, 0.59, 0.624),
            gamma_doppler_p1 = C(0.22, 0.8, 0.743),
            gamma_doppler_p2 = C(0.79, 0.8, 0.596),
            gamma_doppler_p3 = C(0.423, 0.8, 0.552),
            gamma_doppler_p4 = C(0.8, 0.8, 0.53),
            marblefade = C(0.8, 0.345, 0.204),
            doppler_ruby = C(0.521, 0.198, 0.028),
            tiger = C(0.665, 0.426, 0.11),
            doppler_p2 = C(0.8, 0.336, 0.44),
            doppler_sapphire = C(0.2, 0.28, 0.8),
            doppler_blackpearl = C(0.256, 0.208, 0.496),
            slaughter = C(0.76, 0.496, 0.496),
            freehand = C(0.48, 0.48, 0.496),
        },
        centre = { 499.1, 528.3 },
        fadeDir = { 0.4149, 0.9099 }, fadeMid = { 504.7, 540.7 }, fadeLen = 903.4,
        fadeParts = {
            { rect = { 0, 0, 525, 1024 }, dir = { 0.0, -1.0 }, mid = { 282.0, 337.0 }, len = 600.0 },
            { rect = { 525, 0, 1024, 1024 }, dir = { 0.0, 1.0 }, mid = { 716.0, 717.0 }, len = 600.0 },
        },
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/daggers_exponent", ["$phongboost"] = "8", ["$phongalbedoboost"] = "100", ["$phongfresnelranges"] = "[.2 .5 1]", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.08 .08 .08]" },
        classes = {
            csgo_daggers_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_boreal = { skin = "boreal", material = "models/csgo_knife/knife_push_boreal", fallbackSeed = 0 },
            csgo_daggers_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_push_bright_water", fallbackSeed = 0 },
            csgo_daggers_case = { skin = "case", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_damascus = { skin = "damascus", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_push_ddpat", fallbackSeed = 0 },
            csgo_daggers_fade = { skin = "fade", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_freehand = { skin = "freehand", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_night = { skin = "night", material = "models/csgo_knife/knife_push_night" },
            csgo_daggers_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_tiger = { skin = "tiger", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_ultraviolet = { skin = "ultraviolet", material = "models/csgo_knife/knife_push_ultraviolet" },
            csgo_daggers_webs = { skin = "crimsonweb", material = "models/csgo_knife/knife_push_webs", fallbackSeed = 0 },
            csgo_daggers_doppler = { skin = "doppler", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_stained = { skin = "stained", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_push", skinTexture = MAT .. "knife_daggers_black_laminate" },
            csgo_daggers_scorched = { skin = "scorched", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
            csgo_daggers_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_push", vmt = "painted", fallbackSeed = 0 },
        },
    },
    navaja = {
        wearScale = 1.45,
        texture = "models/csgo_knife/horizon/knife_gypsy_jack",
        layer = MAT .. "knife_navaja_layer",
        viewCrop = { 0.003, 0.003, 0.391, 0.879 },
        handleMask = MAT .. "knife_navaja_handle",
        wear = MAT .. "knife_navaja_wear",
        ao = MAT .. "knife_navaja_cs2ao",
        gloss = "models/csgo_knife/knife_navaja_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_navaja_grid",
        size = 1024,
        centre = { 185.6, 459.9 },
        fadeDir = { -0.0417, -0.9991 }, fadeMid = { 185.1, 448.8 }, fadeLen = 886.2,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/navaja_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_navaja_fade = { skin = "fade", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_case = { skin = "case", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_marblefade = { skin = "marblefade", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_navaja_crimsonweb_handle" },
            csgo_navaja_damascus = { skin = "damascus", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_slaughter = { skin = "slaughter", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_tiger = { skin = "tiger", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_boreal = { skin = "boreal", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_navaja_boreal_handle" },
            csgo_navaja_ddpat = { skin = "ddpat", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_navaja_ddpat_handle" },
            csgo_navaja_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_stained = { skin = "stained", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_night = { skin = "night", material = "models/csgo_knife/horizon/knife_gypsy_jack", skinTexture = MAT .. "knife_navaja_night" },
            csgo_navaja_scorched = { skin = "scorched", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler = { skin = "doppler", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_bright_water = { skin = "bright_water", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_navaja_bright_water_handle" },
            csgo_navaja_freehand = { skin = "freehand", material = "models/csgo_knife/horizon/knife_gypsy_jack", vmt = "painted", fallbackSeed = 0 },
            csgo_navaja_lore = { skin = "lore", material = "models/csgo_knife/horizon/knife_gypsy_jack", skinTexture = MAT .. "knife_navaja_lore" },
            csgo_navaja_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/horizon/knife_gypsy_jack", skinTexture = MAT .. "knife_navaja_black_laminate" },
        },
    },
    stiletto = {
        wearScale = 1.45,
        texture = "models/csgo_knife/horizon/knife_stiletto",
        layer = MAT .. "knife_stiletto_layer",
        viewCrop = { 0.003, 0.003, 0.103, 0.866 },
        handleMask = MAT .. "knife_stiletto_handle",
        wear = MAT .. "knife_stiletto_wear",
        ao = MAT .. "knife_stiletto_cs2ao",
        gloss = "models/csgo_knife/knife_stiletto_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_stiletto_grid",
        size = 1024,
        centre = { 53.2, 436.6 },
        fadeDir = { -0.0591, -0.9983 }, fadeMid = { 53.2, 436.9 }, fadeLen = 858.6,
        fadeParts = {
            { rect = { 0, 0, 105, 1024 }, dir = { -0.0591, -0.9983 }, mid = { 53.2, 436.9 }, len = 858.6 },
            { rect = { 105, 0, 1024, 1024 }, dir = { -0.0107, 0.9999 }, mid = { 161.1, 556.3 }, len = 918.1 },
        },
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/stiletto_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1" },
        classes = {
            csgo_stiletto_fade = { skin = "fade", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_case = { skin = "case", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_marblefade = { skin = "marblefade", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_stiletto_crimsonweb_handle" },
            csgo_stiletto_damascus = { skin = "damascus", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_slaughter = { skin = "slaughter", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_tiger = { skin = "tiger", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_boreal = { skin = "boreal", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_stiletto_boreal_handle" },
            csgo_stiletto_ddpat = { skin = "ddpat", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_stiletto_ddpat_handle" },
            csgo_stiletto_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_stained = { skin = "stained", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_night = { skin = "night", material = "models/csgo_knife/horizon/knife_stiletto", skinTexture = MAT .. "knife_stiletto_night" },
            csgo_stiletto_scorched = { skin = "scorched", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler = { skin = "doppler", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_bright_water = { skin = "bright_water", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_stiletto_bright_water_handle" },
            csgo_stiletto_freehand = { skin = "freehand", material = "models/csgo_knife/horizon/knife_stiletto", vmt = "painted", fallbackSeed = 0 },
            csgo_stiletto_lore = { skin = "lore", material = "models/csgo_knife/horizon/knife_stiletto", skinTexture = MAT .. "knife_stiletto_lore" },
            csgo_stiletto_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/horizon/knife_stiletto", skinTexture = MAT .. "knife_stiletto_black_laminate" },
        },
    },
    talon = {
        wearScale = 1.45,
        texture = "models/csgo_knife/horizon/knife_widowmaker",
        layer = MAT .. "knife_talon_layer",
        viewCrop = { 0.049, 0.003, 0.997, 0.447 },
        handleMask = MAT .. "knife_talon_handle",
        wear = MAT .. "knife_talon_wear",
        ao = MAT .. "knife_talon_cs2ao",
        gloss = "models/csgo_knife/knife_talon_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_talon_grid",
        size = 1024,
        centre = { 377.2, 169.7 },
        fadeDir = { 0.8029, -0.5961 }, fadeMid = { 459.7, 108.5 }, fadeLen = 950.1,
        fadeShift = 0.15,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/talon_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1" },
        classes = {
            csgo_talon_fade = { skin = "fade", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_case = { skin = "case", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_marblefade = { skin = "marblefade", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_talon_crimsonweb_handle" },
            csgo_talon_damascus = { skin = "damascus", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_slaughter = { skin = "slaughter", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_tiger = { skin = "tiger", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_boreal = { skin = "boreal", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_talon_boreal_handle" },
            csgo_talon_ddpat = { skin = "ddpat", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_talon_ddpat_handle" },
            csgo_talon_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_stained = { skin = "stained", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_night = { skin = "night", material = "models/csgo_knife/horizon/knife_widowmaker", skinTexture = MAT .. "knife_talon_night" },
            csgo_talon_scorched = { skin = "scorched", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler = { skin = "doppler", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_bright_water = { skin = "bright_water", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_talon_bright_water_handle" },
            csgo_talon_freehand = { skin = "freehand", material = "models/csgo_knife/horizon/knife_widowmaker", vmt = "painted", fallbackSeed = 0 },
            csgo_talon_lore = { skin = "lore", material = "models/csgo_knife/horizon/knife_widowmaker", skinTexture = MAT .. "knife_talon_lore" },
            csgo_talon_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/horizon/knife_widowmaker", skinTexture = MAT .. "knife_talon_black_laminate" },
        },
    },
    ursus = {
        wearScale = 1.45,
        texture = "models/csgo_knife/horizon/knife_ursus",
        layer = MAT .. "knife_ursus_layer",
        viewCrop = { 0.003, 0.003, 0.469, 0.966 },
        handleMask = MAT .. "knife_ursus_handle",
        wear = MAT .. "knife_ursus_wear",
        ao = MAT .. "knife_ursus_cs2ao",
        gloss = "models/csgo_knife/knife_ursus_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_ursus_grid",
        size = 1024,
        centre = { 239.0, 516.1 },
        fadeDir = { -0.0011, -1.0 }, fadeMid = { 239.0, 497.0 }, fadeLen = 970.0,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/ursus_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[ 0.5 0.5 0.55 ]" },
        classes = {
            csgo_ursus_fade = { skin = "fade", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_case = { skin = "case", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_marblefade = { skin = "marblefade", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_ursus_crimsonweb_handle" },
            csgo_ursus_damascus = { skin = "damascus", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_slaughter = { skin = "slaughter", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_tiger = { skin = "tiger", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_boreal = { skin = "boreal", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_ursus_boreal_handle" },
            csgo_ursus_ddpat = { skin = "ddpat", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_ursus_ddpat_handle" },
            csgo_ursus_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_stained = { skin = "stained", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_night = { skin = "night", material = "models/csgo_knife/horizon/knife_ursus", skinTexture = MAT .. "knife_ursus_night" },
            csgo_ursus_scorched = { skin = "scorched", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler = { skin = "doppler", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_bright_water = { skin = "bright_water", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_ursus_bright_water_handle" },
            csgo_ursus_freehand = { skin = "freehand", material = "models/csgo_knife/horizon/knife_ursus", vmt = "painted", fallbackSeed = 0 },
            csgo_ursus_lore = { skin = "lore", material = "models/csgo_knife/horizon/knife_ursus", skinTexture = MAT .. "knife_ursus_lore" },
            csgo_ursus_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/horizon/knife_ursus", skinTexture = MAT .. "knife_ursus_black_laminate" },
        },
    },
    kukri = {
        texture = "models/csgo_knife/knife_kukri",
        layer = MAT .. "knife_kukri_layer",
        viewCrop = { 0.003, 0.003, 0.478, 0.998 },
        handleMask = MAT .. "knife_kukri_handle",
        wear = MAT .. "knife_kukri_wear",
        ao = MAT .. "knife_kukri_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_kukri_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_kukri_grid",
        size = 1024,
        centre = { 226.6, 529.0 },
        fadeDir = { -0.0401, -0.9992 }, fadeMid = { 226.1, 514.5 }, fadeLen = 1012.9,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/kukri_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_kukri_fade = { skin = "fade", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_case_hardened = { skin = "case", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_crimson_web = { skin = "crimsonweb", material = "models/csgo_knife/knife_kukri_crimson_web", fallbackSeed = 0 },
            csgo_kukri_damascus = { skin = "damascus", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_tiger = { skin = "tiger", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_boreal_forest = { skin = "boreal", material = "models/csgo_knife/knife_kukri_boreal_forest", fallbackSeed = 0 },
            csgo_kukri_forest_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_kukri_forest_ddpat", fallbackSeed = 0 },
            csgo_kukri_blue_steel = { skin = "bluesteel", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_stained = { skin = "stained", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_night = { skin = "night", material = "models/csgo_knife/knife_kukri", skinTexture = MAT .. "knife_kukri_night" },
            csgo_kukri_scorched = { skin = "scorched", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_night_stripe = { skin = "nightstripe", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler = { skin = "doppler", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_kukri_bright_water_handle" },
            csgo_kukri_freehand = { skin = "freehand", material = "models/csgo_knife/knife_kukri", vmt = "painted", fallbackSeed = 0 },
            csgo_kukri_lore = { skin = "lore", material = "models/csgo_knife/knife_kukri", skinTexture = MAT .. "knife_kukri_lore" },
            csgo_kukri_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_kukri", skinTexture = MAT .. "knife_kukri_black_laminate" },
        },
    },
    classic = {
        texture = "models/csgo_knife/knife_classic",
        layer = MAT .. "knife_classic_layer",
        viewCrop = { 0.609, 0.003, 0.966, 0.998 },
        handleMask = MAT .. "knife_classic_handle",
        wear = MAT .. "knife_classic_wear",
        ao = MAT .. "knife_classic_cs2ao",
        wearScale = 1.45,
        gloss = "models/csgo_knife/knife_classic_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_classic_grid",
        size = 1024,
        centre = { 807.1, 555.7 },
        fadeDir = { -0.0028, -1.0 }, fadeMid = { 807.0, 514.1 }, fadeLen = 1010.6,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/classic_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_classic_fade = { skin = "fade", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_case = { skin = "case", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_classic_crimsonweb_handle" },
            csgo_classic_damascus = { skin = "damascus", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_tiger = { skin = "tiger", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_boreal = { skin = "boreal", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_classic_boreal_handle" },
            csgo_classic_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_classic_ddpat_handle" },
            csgo_classic_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_stained = { skin = "stained", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_night = { skin = "night", material = "models/csgo_knife/knife_classic", skinTexture = MAT .. "knife_classic_night" },
            csgo_classic_scorched = { skin = "scorched", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler = { skin = "doppler", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_classic_bright_water_handle" },
            csgo_classic_freehand = { skin = "freehand", material = "models/csgo_knife/knife_classic", vmt = "painted", fallbackSeed = 0 },
            csgo_classic_lore = { skin = "lore", material = "models/csgo_knife/knife_classic", skinTexture = MAT .. "knife_classic_lore" },
            csgo_classic_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_classic", skinTexture = MAT .. "knife_classic_black_laminate" },
        },
    },
    nomad = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_nomad",
        layer = MAT .. "knife_nomad_layer",
        viewCrop = { 0.443, 0.003, 0.997, 0.998 },
        handleMask = MAT .. "knife_nomad_handle",
        wear = MAT .. "knife_nomad_wear",
        ao = MAT .. "knife_nomad_cs2ao",
        gloss = "models/csgo_knife/knife_nomad_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_nomad_grid",
        size = 1024,
        centre = { 763.3, 435.5 },
        fadeDir = { -0.0996, -0.995 }, fadeMid = { 770.9, 511.7 }, fadeLen = 1010.6,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/nomad_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_nomad_fade = { skin = "fade", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_case = { skin = "case", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_nomad_crimsonweb_handle" },
            csgo_nomad_damascus = { skin = "damascus", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_tiger = { skin = "tiger", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_boreal = { skin = "boreal", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_nomad_boreal_handle" },
            csgo_nomad_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_nomad_ddpat_handle" },
            csgo_nomad_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_stained = { skin = "stained", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_night = { skin = "night", material = "models/csgo_knife/knife_nomad", skinTexture = MAT .. "knife_nomad_night" },
            csgo_nomad_scorched = { skin = "scorched", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler = { skin = "doppler", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_nomad_bright_water_handle" },
            csgo_nomad_freehand = { skin = "freehand", material = "models/csgo_knife/knife_nomad", vmt = "painted", fallbackSeed = 0 },
            csgo_nomad_lore = { skin = "lore", material = "models/csgo_knife/knife_nomad", skinTexture = MAT .. "knife_nomad_lore" },
            csgo_nomad_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_nomad", skinTexture = MAT .. "knife_nomad_black_laminate" },
        },
    },
    paracord = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_paracord",
        layer = MAT .. "knife_paracord_layer",
        viewCrop = { 0.555, 0.003, 0.997, 0.998 },
        handleMask = MAT .. "knife_paracord_handle",
        wear = MAT .. "knife_paracord_wear",
        ao = MAT .. "knife_paracord_cs2ao",
        gloss = "models/csgo_knife/knife_paracord_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_paracord_grid",
        size = 1024,
        centre = { 793.1, 515.7 },
        fadeDir = { -0.0292, -0.9996 }, fadeMid = { 793.0, 511.0 }, fadeLen = 1016.1,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/paracord_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_paracord_fade = { skin = "fade", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_case = { skin = "case", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_paracord_crimsonweb_handle" },
            csgo_paracord_damascus = { skin = "damascus", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_tiger = { skin = "tiger", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_boreal = { skin = "boreal", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_paracord_boreal_handle" },
            csgo_paracord_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_paracord_ddpat_handle" },
            csgo_paracord_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_stained = { skin = "stained", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_night = { skin = "night", material = "models/csgo_knife/knife_paracord", skinTexture = MAT .. "knife_paracord_night" },
            csgo_paracord_scorched = { skin = "scorched", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler = { skin = "doppler", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_paracord_bright_water_handle" },
            csgo_paracord_freehand = { skin = "freehand", material = "models/csgo_knife/knife_paracord", vmt = "painted", fallbackSeed = 0 },
            csgo_paracord_lore = { skin = "lore", material = "models/csgo_knife/knife_paracord", skinTexture = MAT .. "knife_paracord_lore" },
            csgo_paracord_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_paracord", skinTexture = MAT .. "knife_paracord_black_laminate" },
        },
    },
    skeleton = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_skeleton",
        layer = MAT .. "knife_skeleton_layer",
        viewCrop = { 0.349, 0.003, 0.989, 0.998 },
        handleMask = MAT .. "knife_skeleton_handle",
        wear = MAT .. "knife_skeleton_wear",
        ao = MAT .. "knife_skeleton_cs2ao",
        gloss = "models/csgo_knife/knife_skeleton_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_skeleton_grid",
        size = 1024,
        centre = { 588.7, 517.5 },
        fadeDir = { 0.03, -0.9996 }, fadeMid = { 588.9, 512.1 }, fadeLen = 1017.3,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/skeleton_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_skeleton_fade = { skin = "fade", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_case = { skin = "case", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_skeleton_crimsonweb_handle" },
            csgo_skeleton_damascus = { skin = "damascus", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_tiger = { skin = "tiger", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_boreal = { skin = "boreal", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_skeleton_boreal_handle" },
            csgo_skeleton_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_skeleton_ddpat_handle" },
            csgo_skeleton_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_stained = { skin = "stained", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_night = { skin = "night", material = "models/csgo_knife/knife_skeleton", skinTexture = MAT .. "knife_skeleton_night" },
            csgo_skeleton_scorched = { skin = "scorched", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler = { skin = "doppler", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_skeleton_bright_water_handle" },
            csgo_skeleton_freehand = { skin = "freehand", material = "models/csgo_knife/knife_skeleton", vmt = "painted", fallbackSeed = 0 },
            csgo_skeleton_lore = { skin = "lore", material = "models/csgo_knife/knife_skeleton", skinTexture = MAT .. "knife_skeleton_lore" },
            csgo_skeleton_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_skeleton", skinTexture = MAT .. "knife_skeleton_black_laminate" },
        },
    },
    survival = {
        wearScale = 1.45,
        texture = "models/csgo_knife/knife_survival",
        layer = MAT .. "knife_survival_layer",
        viewCrop = { 0.6, 0.003, 0.997, 0.998 },
        handleMask = MAT .. "knife_survival_handle",
        wear = MAT .. "knife_survival_wear",
        ao = MAT .. "knife_survival_cs2ao",
        gloss = "models/csgo_knife/knife_survival_gloss",
        grime = MAT .. "knife_grime",
        gridView = MAT .. "debug_knife_survival_grid",
        size = 1024,
        centre = { 699.0, 545.8 },
        fadeDir = { 0.043, -0.9991 }, fadeMid = { 700.6, 510.2 }, fadeLen = 994.5,
        painted = { ["$phongalbedotint"] = "1", ["$phongexponenttexture"] = "models/csgo_knife/survival_exponent", ["$phongboost"] = "6", ["$phongfresnelranges"] = "[.8 .8 1]", ["$bumpmap"] = "models/csgo_knife/flat_normal", ["$envmap"] = "env_cubemap", ["$basealphaenvmapmask"] = "1", ["$envmapfresnel"] = "1", ["$envmaptint"] = "[.2 .2 .2]" },
        classes = {
            csgo_survival_fade = { skin = "fade", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_case = { skin = "case", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_marblefade = { skin = "marblefade", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_crimsonwebs = { skin = "crimsonweb", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_survival_crimsonweb_handle" },
            csgo_survival_damascus = { skin = "damascus", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_slaughter = { skin = "slaughter", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_tiger = { skin = "tiger", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_boreal = { skin = "boreal", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_survival_boreal_handle" },
            csgo_survival_ddpat = { skin = "ddpat", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_survival_ddpat_handle" },
            csgo_survival_bluesteel = { skin = "bluesteel", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_rustcoat = { skin = "rustcoat", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_stained = { skin = "stained", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_night = { skin = "night", material = "models/csgo_knife/knife_survival", skinTexture = MAT .. "knife_survival_night_pat" },
            csgo_survival_scorched = { skin = "scorched", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_safari_mesh = { skin = "safari_mesh", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_urban_masked = { skin = "urban_masked", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_nightstripe = { skin = "nightstripe", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_ultraviolet = { skin = "ultraviolet_paint", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler = { skin = "doppler", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_p1 = { skin = "doppler_p1", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_p2 = { skin = "doppler_p2", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_p3 = { skin = "doppler_p3", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_p4 = { skin = "doppler_p4", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_ruby = { skin = "doppler_ruby", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_sapphire = { skin = "doppler_sapphire", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_doppler_blackpearl = { skin = "doppler_blackpearl", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_gamma_doppler = { skin = "gamma_doppler_pick", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_gamma_doppler_emerald = { skin = "gamma_doppler", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_gamma_doppler_p1 = { skin = "gamma_doppler_p1", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_gamma_doppler_p2 = { skin = "gamma_doppler_p2", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_gamma_doppler_p3 = { skin = "gamma_doppler_p3", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_gamma_doppler_p4 = { skin = "gamma_doppler_p4", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_bright_water = { skin = "bright_water", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0, handleTexture = MAT .. "knife_survival_bright_water_handle" },
            csgo_survival_freehand = { skin = "freehand", material = "models/csgo_knife/knife_survival", vmt = "painted", fallbackSeed = 0 },
            csgo_survival_lore = { skin = "lore", material = "models/csgo_knife/knife_survival", skinTexture = MAT .. "knife_survival_lore" },
            csgo_survival_black_laminate = { skin = "black_laminate", material = "models/csgo_knife/knife_survival", skinTexture = MAT .. "knife_survival_black_laminate" },
        },
    },
}

P.AnimatedBases = { "doppler_p1", "doppler_p2", "doppler_p3", "doppler_p4", "doppler_ruby", "doppler_sapphire", "doppler_blackpearl", "gamma_doppler_p1", "gamma_doppler_p2", "gamma_doppler_p3", "gamma_doppler_p4", "gamma_doppler", "marblefade" }
P.AnimatedKnives = {}
for kid in pairs(P.Knives) do
    P.AnimatedKnives[kid] = true
end
P.AnimateDefaults = { fps = 30, drift = 0.05, sway = 0.04 }
for _, base in ipairs(P.AnimatedBases) do
    local src = P.Skins[base]
    if (src) then
        local sk = table.Copy(src)
        sk.specials, sk.shades, sk.variants, sk.rotJitter = nil, nil, nil, nil
        sk.name = src.name .. " (Animated)"
        sk.animate = P.AnimateDefaults
        sk.warpId = base
        sk.animatedFrom = base
        P.Skins[base .. "_animated"] = sk
    end
end
P.Skins.marblefade_animated.variants = P.Skins.marblefade.variants
for _, base in ipairs({ "doppler", "gamma_doppler_pick" }) do
    local src = P.Skins[base]
    local pick = {}
    for _, p in ipairs(src.pick) do
        pick[#pick + 1] = { skin = p.skin .. "_animated", label = p.label, chance = p.chance }
    end
    P.Skins[base .. "_animated"] = { name = src.name .. " (Animated)", pick = pick, animatedFrom = base }
end
for kid in pairs(P.AnimatedKnives) do
    local knife = P.Knives[kid]
    local add = {}
    for cls, e in pairs(knife.classes) do
        local sk = P.Skins[e.skin .. "_animated"]
        if (sk and sk.animatedFrom == e.skin) then
            add[cls .. "_animated"] = { skin = e.skin .. "_animated", material = e.material, vmt = e.vmt, fallbackSeed = e.fallbackSeed }
        end
    end
    for cls, e in pairs(add) do
        knife.classes[cls] = e
    end
end
P.NewSkins = { "chromatic_case", "neon_tiger", "zebra_pop", "leopard_pop", "digital_camo", "hex_grid" }
P.NewSkinKnives = { bayonet = true, karambit = true }
for kid in pairs(P.NewSkinKnives) do
    local knife = P.Knives[kid]
    for _, sk in ipairs(P.NewSkins) do
        knife.classes["csgo_" .. kid .. "_" .. sk] = { skin = sk, material = knife.texture, vmt = "painted", fallbackSeed = 0 }
    end
end
P.MarbleSkins = { "kintsugi_marble", "agate_marble", "gilded_marble", "dragon_scale", "carbon_fibre" }
for kid, knife in pairs(P.Knives) do
    for _, sk in ipairs(P.MarbleSkins) do
        knife.classes["csgo_" .. kid .. "_" .. sk] = { skin = sk, material = knife.texture, vmt = "painted", fallbackSeed = 0 }
    end
end
P.AnimatedExtra = { "plasma", "aurora_drift", "lava_flow", "glitch", "energy_sweep", "holo_foil", "frost_creep", "electric_arc", "galaxy", "ripple", "burn", "drip" }
for kid in pairs(P.AnimatedKnives) do
    local knife = P.Knives[kid]
    for _, sk in ipairs(P.AnimatedExtra) do
        knife.classes["csgo_" .. kid .. "_" .. sk] = { skin = sk, material = knife.texture, vmt = "painted", fallbackSeed = 0 }
    end
end

for id, skin in pairs(P.Skins) do
    skin.id = id
end

P.Classes = {}
for kid, knife in pairs(P.Knives) do
    knife.id = kid
    for cls, e in pairs(knife.classes) do
        e.class, e.knife, e.skinData = cls, knife, P.Skins[e.skin]
        e.id = kid .. "_" .. e.skin
        P.Classes[cls] = e
    end
    knife.bySkin = {}
    for cls, e in SortedPairs(knife.classes) do
        if (not knife.bySkin[e.skin] or e.vmt == "painted") then
            knife.bySkin[e.skin] = e
        end
    end
end

function P.WearAmount(wear, skin, knife)
    wear = tonumber(wear) or -1
    if (wear < 0) then
        return 0
    end
    if (skin and skin.wearStyle == "rust") then
        return 0
    end
    local amount = math.Clamp((wear - 0.05) * 0.55, 0, 0.5)
    if (skin and skin.wearStyle == "both") then
        amount = amount * 0.5
    end
    if (knife and knife.wearScale) then
        amount = math.min(amount * knife.wearScale, 0.75)
    end
    return amount
end

function P.GrimeAmount(wear, skin)
    wear = tonumber(wear) or -1
    if (wear < 0) then
        return 0
    end
    if (not skin or (skin.wearStyle != "rust" and skin.wearStyle != "both")) then
        return 0
    end
    return math.Clamp(wear * 0.9, 0, 0.75)
end
P.DefaultBrightness = 1
local function Brightness(skin)
    return skin.brightness or P.DefaultBrightness
end

local NTAB, IA, IM, IQ, IR = 32, 16807, 2147483647, 127773, 2836
local NDIV = 1 + math.floor((IM - 1) / NTAB)
local AM, RNMX = 1 / IM, 1 - 1.2e-7

local function stream(seed)
    return { idum = -math.abs(seed), iy = 0, iv = {} }
end

function P.Next(st)
    local k
    if (st.idum <= 0 or st.iy == 0) then
        st.idum = (-st.idum < 1) and 1 or -st.idum
        for j = NTAB + 7, 0, -1 do
            k = math.floor(st.idum / IQ)
            st.idum = IA * (st.idum - k * IQ) - IR * k
            if (st.idum < 0) then
                st.idum = st.idum + IM
            end
            if (j < NTAB) then
                st.iv[j] = st.idum
            end
        end
        st.iy = st.iv[0]
    end
    k = math.floor(st.idum / IQ)
    st.idum = IA * (st.idum - k * IQ) - IR * k
    if (st.idum < 0) then
        st.idum = st.idum + IM
    end
    local j = math.floor(st.iy / NDIV)
    if (j >= NTAB or j < 0) then
        j = j % NTAB
    end
    st.iy = st.iv[j]
    st.iv[j] = st.idum
    return st.iy
end

local function randFloat(st, lo, hi)
    local f = AM * P.Next(st)
    if (f > RNMX) then
        f = RNMX
    end
    return f * (hi - lo) + lo
end

function P.Placement(skin, seed)
    local st = stream(seed)
    local pl = { scale = skin.scale or 1, rot = skin.rot or 0, ox = 0, oy = 0, colors = skin.colors, bright = skin.bright or 1 }
    if (skin.roll == "fade") then
        pl.fade = randFloat(st, 0, 1)
    elseif (skin.roll == "offset") then
        pl.ox, pl.oy = randFloat(st, 0, 1), randFloat(st, 0, 1)
    elseif (skin.roll == "offset_rotate") then
        pl.ox, pl.oy = randFloat(st, 0, 1), randFloat(st, 0, 1)
        pl.rot = randFloat(st, 0, 360)
    elseif (skin.roll == "cs2") then
        local r = skin.cs2
        pl.ox = randFloat(st, r.ox[1], r.ox[2])
        pl.oy = randFloat(st, r.oy[1], r.oy[2])
        pl.rot = randFloat(st, r.rot[1], r.rot[2])
        if (skin.slide == "blade") then
            pl.slide, pl.oy = pl.oy, 0
        end
    elseif (skin.roll == "phase") then
        pl.ox, pl.oy = randFloat(st, 0, 1), randFloat(st, 0, 1)
        local r = randFloat(st, 0, 1)
        local ph
        if (skin.rare and r < skin.rare.chance) then
            ph = skin.rare
        else
            local rest = skin.rare and (r - skin.rare.chance) / (1 - skin.rare.chance) or r
            ph = skin.phases[math.min(#skin.phases, 1 + math.floor(rest * #skin.phases))]
        end
        pl.colors, pl.bright, pl.label = ph.colors, ph.bright or 1, ph.name
        if (ph.rot) then
            pl.rot = ph.rot
        end
    end
    if (skin.rotJitter) then
        pl.rot = pl.rot + randFloat(st, -skin.rotJitter, skin.rotJitter)
    end
    if (skin.variants) then
        local r, acc = randFloat(st, 0, 1), 0
        for _, v in ipairs(skin.variants) do
            acc = acc + v.chance
            if (r < acc) then
                pl.colors, pl.label = v.colors or pl.colors, v.name
                pl.gain, pl.add = v.gain, v.add
                pl.fx = v.fx
                break
            end
        end
    end
    if (skin.specials) then
        local r, acc = randFloat(st, 0, 1), 0
        for _, sp in ipairs(skin.specials) do
            acc = acc + sp.chance
            if (r < acc) then
                pl.colors, pl.special = P.SpecialColors(skin, sp), sp.name
                break
            end
        end
    end
    if (skin.shades and not pl.special) then
        local r, acc = randFloat(st, 0, 1), 0
        for _, sh in ipairs(skin.shades) do
            acc = acc + sh.chance
            if (r < acc) then
                pl.colors, pl.shade = P.ShadeColors(pl.colors, sh), sh.name
                break
            end
        end
    end
    pl.label = pl.label or skin.label or ("Pattern #" .. seed)
    if (pl.special) then
        pl.label = pl.special
    elseif (pl.shade) then
        pl.label = pl.shade
    end
    return pl
end

function P.ShadeColors(base, sh)
    sh.cache = sh.cache or {}
    if (sh.cache[base]) then
        return sh.cache[base]
    end
    local out, t = {}, sh.amount or 0.3
    for i, c in ipairs(base) do
        local k = (i == 1) and t * 0.5 or t
        out[i] = { c[1] + (sh.tint[1] - c[1]) * k, c[2] + (sh.tint[2] - c[2]) * k, c[3] + (sh.tint[3] - c[3]) * k }
    end
    sh.cache[base] = out
    return out
end

function P.SpecialColors(skin, sp)
    if (sp.colors) then
        return sp.colors
    end
    local base, out = skin.colors, {}
    if (sp.lean) then
        for i, c in ipairs(base) do
            local t = (i < #base) and 0.35 or 0
            out[i] = { c[1] + (sp.lean[1] - c[1]) * t, c[2] + (sp.lean[2] - c[2]) * t, c[3] + (sp.lean[3] - c[3]) * t }
        end
    else
        local best, bestD = 1, math.huge
        for i, c in ipairs(base) do
            local d = (c[1] - sp.dark[1]) ^ 2 + (c[2] - sp.dark[2]) ^ 2 + (c[3] - sp.dark[3]) ^ 2
            if (d < bestD) then
                best, bestD = i, d
            end
        end
        for i, c in ipairs(base) do
            local k = (i == best) and 0.8 or 0.45
            out[i] = { c[1] * k, c[2] * k, c[3] * k }
        end
    end
    sp.colors = out
    return out
end

function P.PickEntry(entry, p)
    local k = entry.knife
    return (p.skin and k.bySkin and k.bySkin[p.skin]) or (p.class and P.Classes[p.class]) or entry
end

function P.Resolve(entry, seed)
    local pick = entry and entry.skinData and entry.skinData.pick
    if (not pick or not seed or seed < 0) then
        return entry, nil
    end
    local r = randFloat(stream(seed * 13 + 7), 0, 1)
    local acc = 0
    for _, p in ipairs(pick) do
        acc = acc + p.chance
        if (r < acc) then
            return P.PickEntry(entry, p), p.label
        end
    end
    local last = pick[#pick]
    return P.PickEntry(entry, last), last.label
end

function P.Describe(class, seed)
    local e = P.Classes[class]
    if (not e or not seed or seed < 0) then
        return nil
    end
    if (e.skinData.pick) then
        local pe, label = P.Resolve(e, seed)
        local pl = pe and pe.skinData and (pe.skinData.specials or pe.skinData.shades) and P.Placement(pe.skinData, seed)
        local extra = pl and (pl.special or pl.shade)
        return extra and (label .. " " .. extra) or label
    end
    return P.Placement(e.skinData, seed).label
end

local POOL = 16
local slots, byKey, queue = {}, {}, {}
local drawMats = {}

local function drawMat(name, tex)
    local m = drawMats[name]
    if (not m) then
        m = CreateMaterial("vcpat_draw_" .. name, "UnlitGeneric", {
            ["$basetexture"] = "color/white",
            ["$translucent"] = "1",
            ["$vertexcolor"] = "1",
            ["$vertexalpha"] = "1",
            ["$ignorez"] = "1",
            ["$gammacolorread"] = "1",
            ["$linearwrite"] = "1",
        })
        drawMats[name] = m
    end
    if (tex) then
        m:SetTexture("$basetexture", tex)
    end
    return m
end

local texCache = {}
local function patternTexture(path)
    if (texCache[path] != nil) then
        return texCache[path] or nil
    end
    local m = CreateMaterial("vcpat_tex_" .. util.CRC(path), "UnlitGeneric", { ["$basetexture"] = path })
    local tex = m and m:GetTexture("$basetexture")
    texCache[path] = (tex and not tex:IsError()) and tex or false
    return texCache[path] or nil
end

local vmtCache = {}
function P.SkinParams(path)
    if (vmtCache[path] != nil) then
        return vmtCache[path]
    end
    local txt = file.Read("materials/" .. path .. ".vmt", "GAME")
    if (not txt) then
        vmtCache[path] = false
        return false
    end
    local shader = string.match(txt, '^%s*"?([%w_]+)"?') or "VertexLitGeneric"
    local kv = util.KeyValuesToTable(txt) or {}
    local params = {}
    for k, v in pairs(kv) do
        if (not istable(v)) then
            params[k] = tostring(v)
        end
    end
    params["$basetexture"] = "color/white"
    vmtCache[path] = { shader = shader, params = params }
    return vmtCache[path]
end

P.Finishes = {
    anodized = { shine = 1.0, phong = 22, envmap = 0.25, gloss = true },
    patina = { shine = 0.85, phong = 16, envmap = 0.15, gloss = true },
    paint = { shine = 0.5, phong = 20, envmap = 0.04 },
    pearl = { shine = 1.0, phong = 10, envmap = 0.2, pearl = true, gloss = true },
    holo = { shine = 1.0, phong = 16, envmap = 0.3, pearl = true, gloss = true },
    marble = { shine = 1.0, phong = 28, envmap = 0.2, gloss = true },
    gem = { shine = 1.0, phong = 40, envmap = 0.45, gloss = true },
}
P.SkinFinish = {
    fade = "anodized", marblefade = "anodized", slaughter = "anodized", tiger = "anodized", freehand = "anodized",
    doppler_p1 = "pearl", doppler_p2 = "pearl", doppler_p3 = "pearl", doppler_p4 = "pearl",
    doppler_ruby = "pearl", doppler_sapphire = "pearl", doppler_blackpearl = "pearl",
    gamma_doppler = "pearl", gamma_doppler_p1 = "pearl", gamma_doppler_p2 = "pearl", gamma_doppler_p3 = "pearl", gamma_doppler_p4 = "pearl",
    case = "patina", damascus = "patina", bluesteel = "patina", rustcoat = "patina", stained = "patina",
    plasma = "anodized", aurora_drift = "anodized", kintsugi_marble = "anodized", agate_marble = "anodized", dragon_scale = "patina", carbon_fibre = "anodized", lava_flow = "patina", glitch = "paint", energy_sweep = "anodized", frost_creep = "anodized", electric_arc = "anodized", galaxy = "anodized", ripple = "anodized", burn = "patina", drip = "anodized", creamy = "paint", chromatic_case = "patina", neon_tiger = "anodized", hex_grid = "anodized",
    zebra_pop = "paint", leopard_pop = "paint", digital_camo = "paint", crimsonweb = "paint", boreal = "paint", ddpat = "paint", bright_water = "paint",
    scorched = "paint", safari_mesh = "paint", urban_masked = "paint", nightstripe = "paint", ultraviolet_paint = "paint",
}
local pearlCv = CreateClientConVar("csgo_knives_pattern_pearl", "1", true, false, "Pearlescent colour shift on Doppler highlights (1 = on, 0 = off)")
local glossCv = CreateClientConVar("csgo_knives_pattern_gloss", "1", true, false, "Glossier blade (tighter highlights) on anodized / metal pattern skins (1 = on, 0 = off)")

function P.Finish(skin)
    if (not skin or skin.baked) then
        return nil
    end
    local f = P.Finishes[skin.finish or P.SkinFinish[skin.animatedFrom or skin.id] or "paint"] or P.Finishes.paint
    local warp = f.pearl and pearlCv:GetBool() and ("models/csgo_knife/warp/" .. (skin.warpId or skin.id))
    if (warp and not file.Exists("materials/" .. warp .. ".vtf", "GAME")) then
        warp = nil
    end
    if (f.pearl and not warp) then
        f = P.Finishes.anodized
    end
    local k = 1
    return {
        shine = math.Clamp((skin.shine or f.shine) * k, 0, 1),
        phong = (skin.phong or f.phong) * k,
        envmap = (skin.envmap or f.envmap) * k,
        warp = warp,
        gloss = (skin.gloss == nil and f.gloss or skin.gloss) and glossCv:GetBool() or false,
    }
end

function P.ApplyFinish(m, skin, knife)
    local f = P.Finish(skin)
    if (not m or not f) then
        return
    end
    if (knife and knife.plainFinish) then
        return
    end
    local k = knife and knife.shineScale or 1
    m:SetFloat("$phongboost", f.phong * k)
    local ek = f.envmap * k * ((knife and knife.envmapScale) or 1)
    m:SetVector("$envmaptint", Vector(ek, ek, ek))
end

local function knifeRT(i, size)
    return GetRenderTargetEx("vcpat_rt_" .. i, size, size, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_NONE, 0, 0, IMAGE_FORMAT_RGBA8888)
end

local function paintRT(size)
    return GetRenderTargetEx("vcpat_paint_" .. size, size, size, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_NONE, 0, 0, IMAGE_FORMAT_RGBA8888)
end

P.PaintedVMT = {
    shader = "VertexLitGeneric",
    params = {
        ["$basetexture"] = "color/white",
        ["$phongalbedotint"] = "1",
        ["$phongdisablehalflambert"] = "1",
        ["$phongexponenttexture"] = "models/csgo_knife/knife_bayonet_ao",
        ["$phong"] = "1",
        ["$phongboost"] = "8",
        ["$phongfresnelranges"] = "[.8 0.5 1]",
        ["$basemapalphaphongmask"] = "1",
    },
}

local paintedCache = {}
function P.PaintedFor(knife)
    if (not knife.painted) then
        return P.PaintedVMT
    end
    if (not paintedCache[knife.id]) then
        local params = { ["$basetexture"] = "color/white", ["$phong"] = "1", ["$phongdisablehalflambert"] = "1", ["$basemapalphaphongmask"] = "1" }
        for k, v in pairs(knife.painted) do
            params[k] = v
        end
        paintedCache[knife.id] = { shader = "VertexLitGeneric", params = params }
    end
    return paintedCache[knife.id]
end

local function slotMaterial(i, entry)
    local sp = P.PaintedFor(entry.knife)
    if (not sp) then
        return nil
    end
    local params = table.Copy(sp.params)
    local f = (not entry.knife.plainFinish) and P.Finish(entry.skinData) or nil
    if (f and f.envmap > 0) then
        params["$envmap"] = "env_cubemap"
        params["$envmapfresnel"] = "1"
        local ek = f.envmap * (entry.knife.shineScale or 1) * (entry.knife.envmapScale or 1)
        params["$envmaptint"] = string.format("[%f %f %f]", ek, ek, ek)
    end
    if (f and f.warp) then
        params["$phongwarptexture"] = f.warp
        params["$phongalbedotint"] = "0"
    end
    local gloss = f and f.gloss and entry.knife.gloss
    if (gloss and file.Exists("materials/" .. gloss .. ".vtf", "GAME")) then
        params["$phongexponenttexture"] = gloss
    else
        gloss = nil
    end
    local m = CreateMaterial("vcpat_" .. entry.id .. "_" .. i .. (f and f.warp and "_pearl" or "") .. (gloss and "_gloss" or ""), sp.shader, params)
    m:SetTexture("$basetexture", knifeRT(i, entry.knife.size))
    P.ApplyFinish(m, entry.skinData, entry.knife)
    return m
end

local function tintVector(r, g, b)
    return Vector(math.max(r, 0) ^ (1 / 2.2), math.max(g, 0) ^ (1 / 2.2), math.max(b, 0) ^ (1 / 2.2))
end

local function drawFull(mat)
    render.SetMaterial(mat)
    render.DrawScreenQuad()
end

local function patternQuad(mat, size, uvAt, r, g, b, rect)
    local x0, y0, x1, y1 = 0, 0, size, size
    if (rect) then
        x0, y0, x1, y1 = rect[1] * size / 1024, rect[2] * size / 1024, rect[3] * size / 1024, rect[4] * size / 1024
    end
    local u0, v0 = uvAt(x0, y0)
    local u1, v1 = uvAt(x1, y0)
    local u2, v2 = uvAt(x0, y1)
    mat:SetMatrix("$basetexturetransform", Matrix({
        { u1 - u0, u2 - u0, 0, u0 },
        { v1 - v0, v2 - v0, 0, v0 },
        { 0, 0, 1, 0 },
        { 0, 0, 0, 1 },
    }))
    mat:SetVector("$color", tintVector(r or 1, g or 1, b or 1))
    if (rect) then
        cam.Start2D()
        surface.SetMaterial(mat)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRect(x0, y0, x1 - x0, y1 - y0)
        cam.End2D()
    else
        drawFull(mat)
    end
end

function P.PatternParts(knife, skin, pl)
    local up = CSGOKnives.UVParts and CSGOKnives.UVParts[knife.id]
    if (up) then
        local base = P.MakeUV(knife, skin, pl)
        local s = 1024 / knife.size
        local parts = {}
        for i, q in ipairs(up) do
            local a, b, c, d, e, f = q[5], q[6], q[7], q[8], q[9], q[10]
            parts[i] = { rect = { q[1], q[2], q[3], q[4] }, uvAt = function(x, y)
                x, y = x * s, y * s
                return base((a * x + b * y + c) / s, (d * x + e * y + f) / s)
            end }
        end
        return parts
    end
    if (skin.roll == "fade" and knife.fadeParts) then
        local parts = {}
        for i, fp in ipairs(knife.fadeParts) do
            local k2 = { size = knife.size, centre = knife.centre, fadeDir = fp.dir, fadeMid = fp.mid, fadeLen = fp.len }
            parts[i] = { uvAt = P.MakeUV(k2, skin, pl), rect = fp.rect }
        end
        return parts
    end
    return { { uvAt = P.MakeUV(knife, skin, pl) } }
end

local function colorOf(c, k)
    return math.min(255, c[1] * k * 255), math.min(255, c[2] * k * 255), math.min(255, c[3] * k * 255)
end

local function startTarget(rt, size)
    render.PushRenderTarget(rt, 0, 0, size, size)
end

local function endTarget()
    render.PopRenderTarget()
end

local FX_BLADES = {
    bayonet = {
        { base = { 1000, 95 }, tip = { 0, 100 }, half = 95, rect = { 0, 0, 1024, 191 } },
        { base = { 1000, 287 }, tip = { 0, 282 }, half = 95, rect = { 0, 191, 1024, 382 }, mirror = true },
    },

    karambit = {
        { base = { 70, 250 }, tip = { 660, 195 }, half = 95, rect = { 0, 80, 650, 350 } },
        { base = { 880, 1000 }, tip = { 990, 420 }, half = 90, rect = { 720, 380, 1024, 1024 } },
    },
    m9 = {
        { base = { 816, 1024 }, tip = { 816, 15 }, half = 215, rect = { 600, 0, 1024, 1024 } },
    },

    butterfly = {
        { base = { 160, 930 }, tip = { 200, 8 }, half = 100, rect = { 0, 0, 300, 1024 } },
    },
    flip = {
        { base = { 1010, 267 }, tip = { 0, 253 }, half = 250, rect = { 0, 0, 1024, 520 } },
    },
    gut = {
        { base = { 553, 835 }, tip = { 0, 830 }, half = 70, rect = { 0, 770, 560, 900 } },
        { base = { 553, 960 }, tip = { 0, 975 }, half = 70, rect = { 0, 900, 560, 1024 } },
        { base = { 0, 470 }, tip = { 1000, 330 }, half = 130, rect = { 0, 280, 1024, 590 } },
        { base = { 0, 700 }, tip = { 995, 880 }, half = 130, rect = { 0, 590, 1024, 940 } },
    },


    falchion = {
        { base = { 300, 920 }, tip = { 330, 10 }, half = 150, rect = { 150, 0, 430, 960 } },
    },
    huntsman = {
        { base = { 215, 1010 }, tip = { 300, 60 }, half = 200, rect = { 60, 0, 460, 1024 } },
    },

    bowie = {
        { base = { 133, 960 }, tip = { 80, 53 }, half = 90, rect = { 0, 0, 330, 1024 } },
    },
    daggers = {
        { base = { 340, 1010 }, tip = { 340, 40 }, half = 210, rect = { 130, 0, 560, 1024 } },
        { base = { 720, 0 }, tip = { 720, 993 }, half = 210, rect = { 510, 0, 920, 1024 } },
    },


    navaja = {
        { base = { 80, 760 }, tip = { 70, 50 }, half = 115, rect = { 0, 30, 180, 790 } },
        { base = { 288, 970 }, tip = { 215, 235 }, half = 115, rect = { 160, 220, 350, 1000 }, mirror = true },
    },


    stiletto = {
        { base = { 50, 860 }, tip = { 45, 0 }, half = 55, rect = { 0, 0, 100, 880 } },
        { base = { 150, 90 }, tip = { 130, 1024 }, half = 55, rect = { 100, 60, 210, 1024 }, mirror = true },
    },

    talon = {
        { base = { 80, 660 }, tip = { 150, 330 }, half = 120, rect = { 0, 300, 260, 700 }, u0 = 0, u1 = 0.3 },
        { base = { 150, 330 }, tip = { 330, 120 }, half = 120, rect = { 40, 40, 420, 420 }, u0 = 0.3, u1 = 0.6 },
        { base = { 330, 120 }, tip = { 650, 35 }, half = 120, rect = { 240, 0, 720, 230 }, u0 = 0.6, u1 = 1 },
        { base = { 944, 364 }, tip = { 874, 694 }, half = 120, rect = { 764, 324, 1024, 724 }, u0 = 0, u1 = 0.3, mirror = true },
        { base = { 874, 694 }, tip = { 694, 904 }, half = 120, rect = { 604, 604, 984, 984 }, u0 = 0.3, u1 = 0.6, mirror = true },
        { base = { 694, 904 }, tip = { 374, 989 }, half = 120, rect = { 304, 794, 784, 1024 }, u0 = 0.6, u1 = 1, mirror = true },
    },


    ursus = {
        { base = { 240, 970 }, tip = { 240, 10 }, half = 240, rect = { 0, 0, 490, 1000 } },
    },
    kukri = {
        { base = { 240, 1024 }, tip = { 240, 0 }, half = 240, rect = { 0, 0, 480, 1024 } },
    },

    classic = {
        { base = { 805, 1024 }, tip = { 805, 0 }, half = 190, rect = { 600, 0, 1024, 1024 } },
    },

    nomad = {
        { base = { 740, 1010 }, tip = { 725, 0 }, half = 300, rect = { 430, 0, 1024, 1024 } },
    },


    paracord = {
        { base = { 787, 1024 }, tip = { 780, 0 }, half = 215, rect = { 560, 0, 1024, 1024 } },
    },

    skeleton = {
        { base = { 765, 1024 }, tip = { 755, 0 }, half = 280, rect = { 450, 0, 1024, 1024 } },
    },

    survival = {
        { base = { 760, 1024 }, tip = { 760, 0 }, half = 260, rect = { 500, 0, 1024, 1024 } },
    },

}
local fxBladeDefault = {}
local fxF = {}

local function fxBlades(knife)
    local list = FX_BLADES[knife.id]
    if (list) then
        return list
    end

    local cached = fxBladeDefault[knife.id]
    if (not cached) then
        local d, m, len = knife.fadeDir, knife.fadeMid, knife.fadeLen
        cached = { { base = { m[1] - d[1] * len * 0.5, m[2] - d[2] * len * 0.5 }, tip = { m[1] + d[1] * len * 0.5, m[2] + d[2] * len * 0.5 }, half = len * 0.18 } }
        fxBladeDefault[knife.id] = cached
    end
    return cached
end

local function fxFrame(blade, s)
    local bx, by = blade.base[1] * s, blade.base[2] * s
    local dx, dy = blade.tip[1] * s - bx, blade.tip[2] * s - by
    local len = math.sqrt(dx * dx + dy * dy)
    local u0 = blade.u0 or 0
    local span = (blade.u1 or 1) - u0
    fxF.bx, fxF.by, fxF.len, fxF.u0 = bx, by, len / span, u0
    fxF.dx, fxF.dy = dx / len, dy / len
    fxF.px, fxF.py = -dy / len, dx / len
    if (blade.mirror) then
        fxF.px, fxF.py = -fxF.px, -fxF.py
    end
    fxF.half = blade.half * s
    fxF.deg = math.deg(math.atan2(-fxF.dy, fxF.dx))
    return fxF
end

local function fxAt(f, u, v)
    local d = (u - f.u0) * f.len
    return f.bx + f.dx * d + f.px * v * f.half, f.by + f.dy * d + f.py * v * f.half
end

local function fxScissor(blade, s)
    local r = blade.rect
    if (r) then
        render.SetScissorRect(r[1] * s, r[2] * s, r[3] * s, r[4] * s, true)
    end
end

local function fxUnscissor(blade)
    if (blade.rect) then
        render.SetScissorRect(0, 0, 0, 0, false)
    end
end

local FX_BAND_STEPS = 12
local FX_BAND_LENGTH = 4096

P.Effects = {}

local function fxHash(n)
    local v = math.sin(n * 12.9898 + 78.233) * 43758.5453
    return v - math.floor(v)
end

local function fxValue(pl, fx, key)
    local over = pl.fx and pl.fx[key]
    if (over != nil) then
        return over
    end
    return fx[key]
end

local function fxWhite()
    local m = drawMat("fx_white", "color/white")
    m:SetVector("$color", VECTOR_1_1_1)
    return m
end

local function glitchRT(size)
    return GetRenderTargetEx("vcpat_glitch_" .. size, size, size, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_NONE, 0, 0, IMAGE_FORMAT_RGBA8888)
end

local fxPrismColor = { 1, 1, 1 }
local fxGradientColor = { 1, 1, 1 }

local function fxGradient(out, list, p)
    local f = math.Clamp(p, 0, 1) * (#list - 1)
    local i = math.min(math.floor(f), #list - 2)
    local t = f - i
    local a, b = list[i + 1], list[i + 2]
    out[1] = a[1] + (b[1] - a[1]) * t
    out[2] = a[2] + (b[2] - a[2]) * t
    out[3] = a[3] + (b[3] - a[3]) * t
    return out
end

local function fxHue(out, h)
    h = h % 1
    out[1] = math.Clamp(math.abs(h * 6 - 3) - 1, 0, 1)
    out[2] = math.Clamp(2 - math.abs(h * 6 - 2), 0, 1)
    out[3] = math.Clamp(2 - math.abs(h * 6 - 4), 0, 1)
    return out
end

local FX_HOLO_STRIPS = 256
local fxVec = Vector()
local fxMeshMaterial

local function fxMeshMat()
    if (not fxMeshMaterial) then
        fxMeshMaterial = CreateMaterial("vcpat_fxmesh", "UnlitGeneric", {
            ["$basetexture"] = "color/white",
            ["$translucent"] = "1",
            ["$vertexcolor"] = "1",
            ["$vertexalpha"] = "1",
            ["$ignorez"] = "1",
            ["$nocull"] = "1",
            ["$gammacolorread"] = "1",
            ["$linearwrite"] = "1",
        })
    end
    return fxMeshMaterial
end

local function fxVertex(x, y, r, g, b, a)
    fxVec:SetUnpacked(x, y, 0)
    mesh.Position(fxVec)
    mesh.Color(r, g, b, a)
    mesh.AdvanceVertex()
end

local function fxQuad(x1, y1, x2, y2, lx, ly, r1, g1, b1, a1, r2, g2, b2, a2)
    fxVertex(x1 - lx, y1 - ly, r1, g1, b1, a1)
    fxVertex(x1 + lx, y1 + ly, r1, g1, b1, a1)
    fxVertex(x2 + lx, y2 + ly, r2, g2, b2, a2)
    fxVertex(x2 - lx, y2 - ly, r2, g2, b2, a2)
end

local function drawBand(cx, cy, dx, dy, width, c, alpha)
    local stripW = width / FX_BAND_STEPS
    local lx, ly = -dy * FX_BAND_LENGTH * 0.5, dx * FX_BAND_LENGTH * 0.5
    local r, g, b = c[1] * 255, c[2] * 255, c[3] * 255
    render.SetMaterial(fxMeshMat())
    mesh.Begin(MATERIAL_QUADS, FX_BAND_STEPS * 2)
    for i = -FX_BAND_STEPS, FX_BAND_STEPS - 1 do
        local k1 = 1 - math.abs(i) / FX_BAND_STEPS
        local k2 = 1 - math.abs(i + 1) / FX_BAND_STEPS
        local o1, o2 = i * stripW, (i + 1) * stripW
        fxQuad(cx + dx * o1, cy + dy * o1, cx + dx * o2, cy + dy * o2, lx, ly, r, g, b, alpha * k1 * k1, r, g, b, alpha * k2 * k2)
    end
    mesh.End()
end

P.Effects.sweep = function(knife, skin, pl, size, fx, now)
    local p = (now % fx.period) / fx.period / fx.travel
    if (p > 1 + fx.trail) then
        return
    end

    local s = size / 1024
    local col = fxValue(pl, fx, "color")
    local core = fxValue(pl, fx, "core")
    local cycle = fxValue(pl, fx, "cycle")
    if (cycle) then
        col = cycle[math.floor(now / fx.period) % #cycle + 1]
    end
    local gradient = fxValue(pl, fx, "gradient")
    if (gradient) then
        col = fxGradient(fxGradientColor, gradient, p)
    end
    if (fxValue(pl, fx, "prism")) then
        col = fxHue(fxPrismColor, p * 0.85)
    end
    local glow = 255 * fx.glow

    cam.Start2D()
    surface.SetMaterial(fxWhite())
    render.OverrideBlend(true, BLEND_SRC_ALPHA, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)

    for _, blade in ipairs(fxBlades(knife)) do
        fxScissor(blade, s)
        local f = fxFrame(blade, s)
        local width = fx.width * f.len

        local trailU = -0.08 + 1.16 * math.Clamp(p - fx.trail * 0.5, 0, 1)
        local tx, ty = fxAt(f, trailU, 0)
        drawBand(tx, ty, f.dx, f.dy, width * 3, col, glow * 0.3 * math.Clamp(1 + fx.trail - p, 0, 1))

        if (p <= 1) then
            local cx, cy = fxAt(f, -0.08 + 1.16 * p, 0)
            drawBand(cx, cy, f.dx, f.dy, width, col, glow)
            drawBand(cx, cy, f.dx, f.dy, width * 0.3, core, 255)
        end

        fxUnscissor(blade)
    end

    render.OverrideBlend(false)
    cam.End2D()
end

P.Effects.holo = function(knife, skin, pl, size, fx, now)
    local view = 0
    local ply = LocalPlayer()
    if (IsValid(ply)) then
        local ang = ENTITY.EyeAngles(ply)
        view = ang.y / fx.yawSpan + ang.p / fx.pitchSpan
    end

    local phase = view + now * fx.drift
    local s = size / 1024
    local d = knife.fadeDir
    local deg = math.deg(math.atan2(-d[2], d[1])) + fx.angle
    local rad = math.rad(deg)
    local dx, dy = math.cos(rad), -math.sin(rad)
    local span = size * 1.5
    local stripW = span / FX_HOLO_STRIPS
    local band = fx.bandWidth * s
    local strength = fxValue(pl, fx, "strength")
    local half = size * 0.5
    local lx, ly = -dy * FX_BAND_LENGTH * 0.5, dx * FX_BAND_LENGTH * 0.5
    local base = (1 - strength) * 255
    local tint = strength * 255

    cam.Start2D()
    render.OverrideBlend(true, BLEND_DST_COLOR, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
    render.SetMaterial(fxMeshMat())
    mesh.Begin(MATERIAL_QUADS, FX_HOLO_STRIPS)
    local o1 = -span * 0.5
    local c = fxHue(fxPrismColor, o1 / band + phase)
    local r1, g1, b1 = base + c[1] * tint, base + c[2] * tint, base + c[3] * tint
    for i = 1, FX_HOLO_STRIPS do
        local o2 = i * stripW - span * 0.5
        c = fxHue(fxPrismColor, o2 / band + phase)
        local r2, g2, b2 = base + c[1] * tint, base + c[2] * tint, base + c[3] * tint
        fxQuad(half + dx * o1, half + dy * o1, half + dx * o2, half + dy * o2, lx, ly, r1, g1, b1, 255, r2, g2, b2, 255)
        o1, r1, g1, b1 = o2, r2, g2, b2
    end
    mesh.End()

    surface.SetMaterial(fxWhite())
    render.OverrideBlend(true, BLEND_SRC_ALPHA, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
    local seed = (pl.baseOx or pl.ox) * 1000
    local glitter = fxValue(pl, fx, "glitter")
    local rainbow = fxValue(pl, fx, "glitterRainbow")
    local gr, gg, gb = glitter[1] * 255, glitter[2] * 255, glitter[3] * 255
    for i = 1, fx.sparkles do
        local h = fxHash(seed + i * 7.31)
        local tw = math.sin(now * fx.twinkle * (0.5 + h) + h * 6.283)
        if (tw > fx.sparkleShow) then
            local k = math.min((tw - fx.sparkleShow) / (1 - fx.sparkleShow) * 1.6, 1)
            local x, y = fxHash(seed + i * 3.17) * size, fxHash(seed + i * 5.53) * size
            local dot = (2 + h * 3) * s
            if (rainbow) then
                local c = fxHue(fxGradientColor, fxHash(seed + i * 9.71))
                gr, gg, gb = c[1] * 255, c[2] * 255, c[3] * 255
            end
            if (i % 2 == 0) then
                dot = (0.5 + h * 3.5) * s
                surface.SetDrawColor(gr, gg, gb, 90 * k)
                surface.DrawTexturedRect(x - dot, y - dot, dot * 3, dot * 3)
            end
            surface.SetDrawColor(gr, gg, gb, 255 * k)
            surface.DrawTexturedRect(x, y, dot, dot)
            surface.DrawTexturedRect(x, y, dot, dot)
        end
    end

    render.OverrideBlend(false)
    cam.End2D()
end

local function fxAdditive()
    render.OverrideBlend(true, BLEND_SRC_ALPHA, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
end

local function fxLine(x1, y1, x2, y2, w)
    local dx, dy = x2 - x1, y2 - y1
    local l = math.sqrt(dx * dx + dy * dy)
    if (l < 0.01) then
        return
    end
    surface.DrawTexturedRectRotated((x1 + x2) * 0.5, (y1 + y2) * 0.5, l + w * 0.5, w, math.deg(math.atan2(-dy, dx)))
end

local function fxDot(x, y, r, cr, cg, cb, a)
    surface.SetDrawColor(cr, cg, cb, a * 0.25)
    surface.DrawTexturedRectRotated(x, y, r * 3, r * 3, 45)
    surface.SetDrawColor(cr, cg, cb, a * 0.5)
    surface.DrawTexturedRectRotated(x, y, r * 1.6, r * 1.6, 45)
    surface.SetDrawColor(cr, cg, cb, a)
    surface.DrawTexturedRectRotated(x, y, r * 0.8, r * 0.8, 45)
end

local function fxFill(f, u0, u1, cr, cg, cb, a0, a1)
    local x1, y1 = fxAt(f, u0, 0)
    local x2, y2 = fxAt(f, u1, 0)
    local l = f.half * 1.2
    render.SetMaterial(fxMeshMat())
    mesh.Begin(MATERIAL_QUADS, 1)
    fxQuad(x1, y1, x2, y2, -f.dy * l, f.dx * l, cr, cg, cb, a0, cr, cg, cb, a1)
    mesh.End()
end

P.Effects.frost = function(knife, skin, pl, size, fx, now)
    local grow, hold, melt = fxValue(pl, fx, "grow"), fxValue(pl, fx, "hold"), fxValue(pl, fx, "melt")
    local permanent, shatter = fxValue(pl, fx, "permanent"), fxValue(pl, fx, "shatter")
    local t = now % (grow + hold + melt + fx.rest)
    local front, alpha, breakK = 0, 1, 0
    if (permanent) then
        t = grow + hold * 0.5
        front = -0.08
    elseif (t < grow) then
        local k = t / grow
        front = 1.08 - k * (2 - k) * 1.16
    elseif (t > grow + hold + melt) then
        return
    elseif (t > grow + hold) then
        front = -0.08
        breakK = (t - grow - hold) / melt
        alpha = 1 - breakK
    else
        front = -0.08
    end

    local s = size / 1024
    local seed = (pl.baseOx or pl.ox) * 1000
    local tint, crystal = fxValue(pl, fx, "tint"), fxValue(pl, fx, "crystal")
    local tr, tg, tb = tint[1] * 255, tint[2] * 255, tint[3] * 255
    local cr, cg, cb = crystal[1] * 255, crystal[2] * 255, crystal[3] * 255
    local flash = math.Clamp(1 - math.abs(t - grow - hold) / 0.12, 0, 1)
    if (permanent) then
        flash = 0
    end

    cam.Start2D()
    surface.SetMaterial(fxWhite())
    for _, blade in ipairs(fxBlades(knife)) do
        fxScissor(blade, s)
        local f = fxFrame(blade, s)

        render.OverrideBlend(false)
        local coverA = shatter and (1 - math.min(breakK * 3, 1)) or alpha
        fxFill(f, front - 0.06, front + 0.02, tr, tg, tb, 0, fx.cover * coverA)
        fxFill(f, front + 0.02, 1.1, tr, tg, tb, fx.cover * coverA, fx.cover * coverA * 1.15)

        fxAdditive()
        for i = 1, fx.crystals do
            local u = fxHash(seed + i * 1.37) * 1.08
            if (u >= front) then
                local size2 = math.min((u - front) * 10, 1)
                local v = fxHash(seed + i * 2.71) * 2 - 1
                local rot = fxHash(seed + i * 6.1) * 60
                local ca = 190 * alpha
                if (shatter and breakK > 0) then
                    local fall = breakK * breakK * (1.5 + fxHash(seed + i * 8.3) * 2.5)
                    u = u + (fxHash(seed + i * 9.1) - 0.5) * breakK * 0.2
                    v = v + (v >= 0 and fall or -fall)
                    rot = rot + breakK * (fxHash(seed + i * 7.7) - 0.5) * 720
                    ca = 230 * (1 - breakK)
                elseif (permanent) then
                    ca = 190 * (0.6 + 0.4 * math.sin(now * 1.3 + i))
                end
                local x, y = fxAt(f, u, v)
                local r = (6 + fxHash(seed + i * 4.13) * 16) * s * size2
                surface.SetDrawColor(cr, cg, cb, ca)
                for k = 0, 2 do
                    surface.DrawTexturedRectRotated(x, y, r * 2, 1.6 * s, rot + k * 60)
                end
            end
        end
        if (flash > 0) then
            fxFill(f, -0.1, 1.1, 255, 255, 255, 120 * flash, 120 * flash)
        end
        fxUnscissor(blade)
    end
    render.OverrideBlend(false)
    cam.End2D()
end

local function fxBolt(x1, y1, x2, y2, key, slot, frac, segs, jag, thick, env, cr, cg, cb, kr, kg, kb)
    local dx, dy = x2 - x1, y2 - y1
    local dist = math.sqrt(dx * dx + dy * dy)
    if (dist < 0.01) then
        return x1, y1
    end
    local nx, ny = -dy / dist, dx / dist
    local px, py = x1, y1
    local mx, my = x1, y1
    for k = 1, segs do
        local q = k / segs
        local off = 0
        if (k < segs) then
            local a = fxHash(key + slot * 0.37 + k * 1.91) - 0.5
            local c = fxHash(key + (slot + 1) * 0.37 + k * 1.91) - 0.5
            off = (a + (c - a) * frac) * dist * jag * math.sin(q * math.pi)
        end
        local qx, qy = x1 + dx * q + nx * off, y1 + dy * q + ny * off
        surface.SetDrawColor(cr, cg, cb, 60 * env)
        fxLine(px, py, qx, qy, 12 * thick)
        surface.SetDrawColor(cr, cg, cb, 200 * env)
        fxLine(px, py, qx, qy, 3.5 * thick)
        surface.SetDrawColor(kr, kg, kb, 255 * env)
        fxLine(px, py, qx, qy, 1.4 * thick)
        if (k == math.floor(segs * 0.5)) then
            mx, my = qx, qy
        end
        px, py = qx, qy
    end
    return mx, my
end

P.Effects.arc = function(knife, skin, pl, size, fx, now)
    local s = size / 1024
    local col, core = fxValue(pl, fx, "color"), fx.core
    local cr, cg, cb = col[1] * 255, col[2] * 255, col[3] * 255
    local kr, kg, kb = core[1] * 255, core[2] * 255, core[3] * 255
    local rainbow = fxValue(pl, fx, "rainbow")
    local tesla = fxValue(pl, fx, "tesla")
    local bolts, bigEvery = fxValue(pl, fx, "bolts"), fxValue(pl, fx, "bigEvery")
    local jit = now * fx.wiggle
    local slot = math.floor(jit)
    local frac = jit - slot

    local bigClock = now / bigEvery
    local bigCycle = math.floor(bigClock)
    local bigStart = bigCycle * bigEvery + fxHash(bigCycle * 2.9) * (bigEvery - fx.bigLife)
    local bigP = (now - bigStart) / fx.bigLife
    local bigEnv = 0
    if (bigP >= 0 and bigP <= 1) then
        bigEnv = math.min(bigP * 12, 1) * (1 - bigP) ^ 1.5
    end
    local blades = fxBlades(knife)
    local bigBlade = math.floor(fxHash(bigCycle * 4.3) * #blades) + 1

    cam.Start2D()
    surface.SetMaterial(fxWhite())
    fxAdditive()
    for bi, blade in ipairs(blades) do
        fxScissor(blade, s)
        local f = fxFrame(blade, s)
        for b = 1, bolts do
            local life = fx.life * (0.75 + 0.5 * fxHash(b * 3.7 + bi))
            local clock = now / life + fxHash(b * 5.3 + bi * 2)
            local cycle = math.floor(clock)
            local p = clock - cycle
            local key = cycle * 17 + b * 7 + bi * 101
            local env = math.sin(p * math.pi) ^ 0.6 * (0.8 + 0.2 * fxHash(slot + b))
            local u0 = 0.05 + fxHash(key) * 0.75 + p * 0.12
            local x1, y1, x2, y2
            if (tesla) then
                x1, y1 = fxAt(f, 0.01, (fxHash(key + 0.8) - 0.5) * 0.3)
                x2, y2 = fxAt(f, 0.3 + fxHash(key + 0.9) * 0.65, fxHash(key + 1.1) * 1.4 - 0.7)
            elseif (fxHash(key + 0.4) < 0.5) then
                x1, y1 = fxAt(f, u0, -0.6)
                x2, y2 = fxAt(f, u0 + 0.06 + fxHash(key + 0.6) * 0.12, 0.6)
            else
                x1, y1 = fxAt(f, u0, fxHash(key + 0.8) * 0.8 - 0.4)
                x2, y2 = fxAt(f, u0 + 0.15 + fxHash(key + 0.9) * 0.15, fxHash(key + 1.1) * 0.8 - 0.4)
            end
            local r, g, b = cr, cg, cb
            if (rainbow) then
                local c = fxHue(fxGradientColor, fxHash(key + 3.3))
                r, g, b = c[1] * 255, c[2] * 255, c[3] * 255
            end
            fxBolt(x1, y1, x2, y2, key, slot, frac, fx.segs, fx.jag, s, env, r, g, b, kr, kg, kb)
            fxDot(x1, y1, 5 * s, r, g, b, 160 * env)
            fxDot(x2, y2, 5 * s, r, g, b, 160 * env)
        end

        if (bigEnv > 0 and bi == bigBlade) then
            local key = bigCycle * 31 + 7
            local u0 = fxHash(key) * 0.3
            local r, g, b = cr, cg, cb
            if (rainbow) then
                local c = fxHue(fxGradientColor, fxHash(key + 3.3))
                r, g, b = c[1] * 255, c[2] * 255, c[3] * 255
            end
            local x1, y1 = fxAt(f, u0, fxHash(key + 0.2) * 0.6 - 0.3)
            local x2, y2 = fxAt(f, u0 + fx.bigSpan * (0.7 + 0.3 * fxHash(key + 0.3)), fxHash(key + 0.4) * 0.6 - 0.3)
            fxFill(f, -0.1, 1.1, r, g, b, 45 * bigEnv, 45 * bigEnv)
            local mx, my = fxBolt(x1, y1, x2, y2, key, slot, frac, fx.segs + 6, fx.jag, s * fx.bigThick, bigEnv, r, g, b, kr, kg, kb)
            for br = 1, fx.branches do
                local bx, by = fxAt(f, u0 + fx.bigSpan * (0.3 + 0.4 * fxHash(key + br * 1.7)), (fxHash(key + br * 2.3) < 0.5) and -0.85 or 0.85)
                fxBolt(mx, my, bx, by, key + br * 13, slot, frac, fx.segs, fx.jag * 1.2, s * fx.bigThick * 0.55, bigEnv, r, g, b, kr, kg, kb)
            end
            fxDot(x1, y1, 10 * s, r, g, b, 220 * bigEnv)
            fxDot(x2, y2, 10 * s, r, g, b, 220 * bigEnv)
        end
        fxUnscissor(blade)
    end
    render.OverrideBlend(false)
    cam.End2D()
end

P.Effects.galaxy = function(knife, skin, pl, size, fx, now)
    local s = size / 1024
    local seed = (pl.baseOy or pl.oy) * 1000
    local star = fxValue(pl, fx, "star")
    local sr, sg, sb = star[1] * 255, star[2] * 255, star[3] * 255
    local shoot = fxValue(pl, fx, "shoot")
    local count = math.floor(fx.starsMin + (fx.starsMax - fx.starsMin) * (pl.baseOx or pl.ox) + 0.5)

    cam.Start2D()
    surface.SetMaterial(fxWhite())
    fxAdditive()
    for i = 1, count do
        local h = fxHash(seed + i * 7.31)
        local tw = 0.55 + 0.45 * math.sin(now * fx.twinkle * (0.4 + h) + h * 6.283)
        local x, y = fxHash(seed + i * 3.17) * size, fxHash(seed + i * 5.53) * size
        local r = (0.8 + h * 1.6) * s
        surface.SetDrawColor(sr, sg, sb, 255 * tw)
        surface.DrawTexturedRect(x - r * 0.5, y - r * 0.5, r, r)
        if (i <= fx.big) then
            local fl = (10 + h * 14) * s * tw
            surface.SetDrawColor(sr, sg, sb, 140 * tw)
            surface.DrawTexturedRectRotated(x, y, fl * 2, 1.2 * s, 0)
            surface.DrawTexturedRectRotated(x, y, 1.2 * s, fl * 2, 0)
            fxDot(x, y, r * 1.6, sr, sg, sb, 255 * tw)
        end
    end

    if (fxValue(pl, fx, "constellation")) then
        local lx, ly
        for i = 1, fx.big do
            local x, y = fxHash(seed + i * 3.17) * size, fxHash(seed + i * 5.53) * size
            if (lx and math.abs(x - lx) + math.abs(y - ly) < 260 * s) then
                surface.SetDrawColor(sr, sg, sb, 70 + 30 * math.sin(now * 0.8 + i))
                fxLine(lx, ly, x, y, 1.6 * s)
            end
            lx, ly = x, y
        end
    end

    local cycle = math.floor(now / shoot)
    local t = now - cycle * shoot
    if (t < 0.7) then
        local blades = fxBlades(knife)
        local blade = blades[math.floor(fxHash(cycle * 3.3) * #blades) + 1]
        fxScissor(blade, s)
        local f = fxFrame(blade, s)
        local v0, v1 = fxHash(cycle * 5.1) * 1.6 - 0.8, fxHash(cycle * 6.7) * 1.6 - 0.8
        local p = t / 0.7
        for k = 0, 7 do
            local a = p - k * 0.035
            local b = a - 0.035
            if (b > -0.1) then
                local x1, y1 = fxAt(f, a * 1.2 - 0.1, v0 + (v1 - v0) * a)
                local x2, y2 = fxAt(f, b * 1.2 - 0.1, v0 + (v1 - v0) * b)
                surface.SetDrawColor(sr, sg, sb, 230 * (1 - k / 8))
                fxLine(x1, y1, x2, y2, (3 - k * 0.3) * s)
            end
        end
        fxUnscissor(blade)
    end

    render.OverrideBlend(false)
    cam.End2D()
end

P.Effects.ripple = function(knife, skin, pl, size, fx, now)
    local s = size / 1024
    local col = fxValue(pl, fx, "color")
    local cr, cg, cb = col[1] * 255, col[2] * 255, col[3] * 255
    local period = fxValue(pl, fx, "period")
    local beats = fxValue(pl, fx, "beats")
    local rainbow = fxValue(pl, fx, "rainbow")
    local rain = fxValue(pl, fx, "rain")
    local life = fxValue(pl, fx, "life")
    local sizeK = fx.sizeMin + (fx.sizeMax - fx.sizeMin) * (pl.baseOy or pl.oy)
    local rateK = fx.rateMin + (fx.rateMax - fx.rateMin) * (pl.baseOx or pl.ox)
    period = period * rateK
    local base = math.floor(now / period)

    cam.Start2D()
    surface.SetMaterial(fxWhite())
    fxAdditive()
    for _, blade in ipairs(fxBlades(knife)) do
        fxScissor(blade, s)
        local f = fxFrame(blade, s)
        local ox, oy = fxAt(f, 0, 0)
        for n = 0, math.ceil(life / period) do
            for bt, beat in ipairs(beats) do
                local age = now - ((base - n) * period + beat * rateK)
                if (age >= 0 and age <= life) then
                    local k = age / life
                    local r = k * f.len * 1.15 * sizeK
                    if (rain) then
                        local key = (base - n) * 7.3 + bt * 1.9
                        ox, oy = fxAt(f, fxHash(key), fxHash(key + 0.5) * 1.6 - 0.8)
                        r = k * f.len * rain * sizeK
                    end
                    local a = (1 - k) ^ 1.5
                    local step = math.pi * 2 / fx.segments
                    local px, py = ox + r, oy
                    if (rainbow) then
                        local c = fxHue(fxGradientColor, (base - n) * 0.17 + beat)
                        cr, cg, cb = c[1] * 255, c[2] * 255, c[3] * 255
                    end
                    for j = 1, fx.segments do
                        local nx, ny = ox + math.cos(j * step) * r, oy + math.sin(j * step) * r
                        surface.SetDrawColor(cr, cg, cb, 70 * a)
                        fxLine(px, py, nx, ny, fx.width * 2.5 * s * (0.6 + 0.4 * sizeK))
                        surface.SetDrawColor(cr, cg, cb, 220 * a)
                        fxLine(px, py, nx, ny, fx.width * 0.6 * s * (0.6 + 0.4 * sizeK))
                        px, py = nx, ny
                    end
                end
            end
        end
        fxUnscissor(blade)
    end
    render.OverrideBlend(false)
    cam.End2D()
end

local function fireRT(size)
    return GetRenderTargetEx("vcpat_fire_" .. size, size, size, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_NONE, 0, 0, IMAGE_FORMAT_RGBA8888)
end

local function fxNoiseQuad(mat, f, sx, sy, tx, ty, alpha, spread)
    mat:SetMatrix("$basetexturetransform", Matrix({
        { sx, 0, 0, tx },
        { 0, sy, 0, ty },
        { 0, 0, 1, 0 },
        { 0, 0, 0, 1 },
    }))
    surface.SetMaterial(mat)
    surface.SetDrawColor(255, 255, 255, alpha)
    local x, y = fxAt(f, 0.5, 0)
    surface.DrawTexturedRectRotated(x, y, f.len * 1.4, f.half * 2.6 * spread, f.deg)
end

local function fxShade(f, u0, u1, g0, g1, spread)
    local x1, y1 = fxAt(f, u0, 0)
    local x2, y2 = fxAt(f, u1, 0)
    local l = f.half * 1.4 * spread
    render.SetMaterial(fxMeshMat())
    mesh.Begin(MATERIAL_QUADS, 1)
    fxQuad(x1, y1, x2, y2, -f.dy * l, f.dx * l, g0, g0, g0, 255, g1, g1, g1, 255)
    mesh.End()
end

P.Effects.burn = function(knife, skin, pl, size, fx, now)
    local noise = patternTexture(fx.noise)
    if (not noise) then
        return
    end

    local s = size / 1024
    local blades = fxBlades(knife)
    local fire = fireRT(size)
    local noiseMat = drawMat("fx_firenoise", noise)
    noiseMat:SetVector("$color", VECTOR_1_1_1)
    local fireMat = drawMat("fx_fire_" .. size, fire)
    local pulse = 0.85 + 0.15 * math.sin(now * 2.3) + 0.08 * math.sin(now * 7.1)
    local hMin, hMax = fxValue(pl, fx, "heightMin"), fxValue(pl, fx, "heightMax")
    local height = hMin + (hMax - hMin) * (pl.baseOy or pl.oy)
    local speedMul = fxValue(pl, fx, "speedMul")
    local spread = fx.spread

    endTarget()
    for li, layer in ipairs(fx.layers) do
        local col = fxValue(pl, fx, layer.color)
        startTarget(fire, size)
        render.Clear(0, 0, 0, 255)
        cam.Start2D()
        for bi, blade in ipairs(blades) do
            fxScissor(blade, s)
            local f = fxFrame(blade, s)
            fxAdditive()
            fxNoiseQuad(noiseMat, f, layer.scale, layer.scale * 0.6 * spread, -now * layer.speed * speedMul + li * 0.31 + bi * 0.17, li * 0.23, 255, spread)
            fxNoiseQuad(noiseMat, f, layer.scale * 2.1, layer.scale * 1.3 * spread, -now * layer.speed * 1.7 * speedMul + li * 0.53, bi * 0.41, 170, spread)
            render.OverrideBlend(true, BLEND_DST_COLOR, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
            surface.SetMaterial(fxWhite())
            fxShade(f, -0.25, -0.06, 0, 0, spread)
            local reach = math.min(layer.reach * height * pulse, 1.1)
            fxShade(f, -0.06, reach, 255, 0, spread)
            fxShade(f, reach, 1.3, 0, 0, spread)
            render.OverrideBlend(true, BLEND_ONE, BLEND_ONE, BLENDFUNC_REVERSE_SUBTRACT, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
            fxShade(f, -0.25, 1.3, layer.bias * 255, layer.bias * 255, spread)
            render.OverrideBlend(false)
            fxUnscissor(blade)
        end
        cam.End2D()
        endTarget()

        startTarget(paintRT(size), size)
        fireMat:SetVector("$color", tintVector(col[1] * layer.gain, col[2] * layer.gain, col[3] * layer.gain))
        render.OverrideBlend(true, BLEND_ONE, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
        drawFull(fireMat)
        render.OverrideBlend(false)
        fireMat:SetVector("$color", VECTOR_1_1_1)
        endTarget()
    end
    startTarget(paintRT(size), size)

    local heat = fxValue(pl, fx, "heat")
    local hr, hg, hb = heat[1] * 255, heat[2] * 255, heat[3] * 255
    cam.Start2D()
    surface.SetMaterial(fxWhite())
    fxAdditive()
    for bi, blade in ipairs(blades) do
        fxScissor(blade, s)
        local f = fxFrame(blade, s)
        fxFill(f, -0.08, fx.ember * height, hr, hg, hb, 90 * pulse, 0)
        for i = 1, fxValue(pl, fx, "sparks") do
            local key = i * 3.91 + bi * 57
            local phase = (now * fx.sparkSpeed * (0.6 + 0.8 * fxHash(key)) + fxHash(key + 0.7)) % 1
            local x, y = fxAt(f, phase * 0.75 * height, (fxHash(key + 2.1) * 2 - 1) * 0.8 * spread + math.sin(now * 2 + i) * 0.05)
            fxDot(x, y, 2.2 * s, 255, 200, 120, 220 * (1 - phase))
        end
        fxUnscissor(blade)
    end
    render.OverrideBlend(false)
    cam.End2D()
end

P.Effects.drip = function(knife, skin, pl, size, fx, now)
    local s = size / 1024
    local col = fxValue(pl, fx, "color")
    local cr, cg, cb = col[1] * 255, col[2] * 255, col[3] * 255
    local seed = (pl.baseOx or pl.ox) * 1000
    local speed, width, trail = fxValue(pl, fx, "speed"), fxValue(pl, fx, "width"), fxValue(pl, fx, "trail")

    cam.Start2D()
    surface.SetMaterial(fxWhite())
    for bi, blade in ipairs(fxBlades(knife)) do
        fxScissor(blade, s)
        local f = fxFrame(blade, s)
        for i = 1, fxValue(pl, fx, "drips") do
            local key = seed + i * 4.77 + bi * 31
            local h = fxHash(key)
            local cycle = (1 / speed) * (0.8 + 0.6 * h)
            local phase = ((now + fxHash(key + 0.3) * cycle) / cycle) % 1
            local head = phase ^ 1.4 * 1.25 - 0.08
            local lane = fxHash(key + 0.9) * 1.6 - 0.8
            local tail = math.max(head - trail, -0.08)
            local fade = math.Clamp((1 - phase) * 4, 0, 1)

            render.OverrideBlend(false)
            local steps = 8
            for k = 0, steps - 1 do
                local a = tail + (head - tail) * k / steps
                local b = tail + (head - tail) * (k + 1) / steps
                local wob = math.sin(a * 18 + h * 6) * 0.03
                local x1, y1 = fxAt(f, a, lane + wob)
                local x2, y2 = fxAt(f, b, lane + math.sin(b * 18 + h * 6) * 0.03)
                surface.SetDrawColor(cr, cg, cb, 220 * fade * (k + 1) / steps)
                fxLine(x1, y1, x2, y2, (3 + 3 * (k + 1) / steps) * width * s)
            end
            local x, y = fxAt(f, head, lane + math.sin(head * 18 + h * 6) * 0.03)
            fxDot(x, y, 7 * width * s, cr, cg, cb, 255 * fade)

            fxAdditive()
            surface.SetDrawColor(255, 255, 255, 150 * fade * fxValue(pl, fx, "sheen"))
            surface.DrawTexturedRectRotated(x - f.px * 2 * s, y - f.py * 2 * s, 3 * s, 3 * s, 45)
        end
        fxUnscissor(blade)
    end
    render.OverrideBlend(false)
    cam.End2D()
end

P.Effects.glitch = function(knife, skin, pl, size, fx, now)
    local cycle = math.floor(now / fx.period)
    local start = (cycle + fxHash(cycle) * (1 - fx.burst / fx.period)) * fx.period
    local t = now - start
    if (t < 0 or t > fx.burst) then
        return
    end

    local step = math.floor(now * fx.steps)
    local s = size / 1024
    local copy = glitchRT(size)

    endTarget()
    render.CopyTexture(paintRT(size), copy)
    startTarget(paintRT(size), size)

    local copyMat = drawMat("fx_glitch_" .. size, copy)
    copyMat:SetVector("$color", VECTOR_1_1_1)

    local a, b = fxValue(pl, fx, "splitA"), fxValue(pl, fx, "splitB")
    local split = fx.split * s

    cam.Start2D()
    surface.SetMaterial(copyMat)
    surface.SetDrawColor(a[1] * 255, a[2] * 255, a[3] * 255, fx.ghost)
    surface.DrawTexturedRect(split, 0, size, size)
    surface.SetDrawColor(b[1] * 255, b[2] * 255, b[3] * 255, fx.ghost)
    surface.DrawTexturedRect(-split, 0, size, size)

    surface.SetDrawColor(255, 255, 255, 255)
    for i = 1, fx.slices do
        local y = math.floor(fxHash(step * 31 + i) * size)
        local h = math.floor((0.01 + fxHash(step * 17 + i) * 0.05) * size)
        local dx = (fxHash(step * 13 + i) - 0.5) * 2 * fx.shift * s
        surface.DrawTexturedRectUV(dx, y, size, h, 0, y / size, 1, (y + h) / size)
    end

    surface.SetMaterial(fxWhite())
    for i = 1, fx.blocks do
        local c = (i % 2 == 0) and a or b
        local w = (8 + fxHash(step * 7 + i) * 40) * s
        local h = (4 + fxHash(step * 11 + i) * 16) * s
        surface.SetDrawColor(c[1] * 255, c[2] * 255, c[3] * 255, 220)
        surface.DrawTexturedRect(fxHash(step * 3 + i) * size, fxHash(step * 5 + i) * size, w, h)
    end

    cam.End2D()
end

P.Effects.lava = function(knife, skin, pl, size, fx, now)
    local tex = patternTexture(fx.image)
    if (not tex) then
        return
    end

    local flowPl = { scale = fx.scale, rot = pl.rot + fx.rot, ox = pl.oy, oy = pl.ox, slide = (now % 3600) * fx.flow, colors = pl.colors }
    local glow = fxValue(pl, fx, "glow")
    local k = fx.strength * (1 + math.sin(now * fx.pulse) * 0.25)

    render.OverrideBlend(true, BLEND_ONE, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
    for _, part in ipairs(P.PatternParts(knife, skin, flowPl)) do
        patternQuad(drawMat("fx_lava", tex), size, part.uvAt, glow[1] * k, glow[2] * k, glow[3] * k, part.rect)
    end

    local solid = fxWhite()
    solid:SetVector("$color", tintVector(glow[1] * fx.bias, glow[2] * fx.bias, glow[3] * fx.bias))
    render.OverrideBlend(true, BLEND_ONE, BLEND_ONE, BLENDFUNC_REVERSE_SUBTRACT, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
    drawFull(solid)
    solid:SetVector("$color", VECTOR_1_1_1)
    render.OverrideBlend(false)
end

function P.MakeUV(knife, skin, pl)
    local size = knife.size
    local uvAt
    if (skin.roll == "fade") then
        local d, m, L = knife.fadeDir, knife.fadeMid, knife.fadeLen
        local shift = (skin.shift or 0) + (knife.fadeShift or 0) + (pl.fade - 0.5) * (skin.range or 0.4)
        local stretch, start = skin.stretch or 0.9, skin.start or 0.1
        uvAt = function(x, y)
            local t = ((x - m[1]) * d[1] + (y - m[2]) * d[2]) / L + 0.5
            return t * stretch + start + shift, 0.5
        end
    else
        local cx, cy = knife.centre[1], knife.centre[2]
        if (skin.pivot == "texture") then
            cx, cy = 0, 0
        end
        if (pl.slide and knife.fadeDir) then
            local d = knife.fadeDir
            cx = cx - pl.slide * d[1] * size / pl.scale
            cy = cy - pl.slide * d[2] * size / pl.scale
        end
        local a = math.rad(pl.rot + (knife.patRot or 0))
        local cs, sn = math.cos(a), math.sin(a)
        uvAt = function(x, y)
            local qx, qy = (x - cx) / size, (y - cy) / size
            return (qx * cs - qy * sn) * pl.scale + 0.5 + pl.ox, (qx * sn + qy * cs) * pl.scale + 0.5 + pl.oy
        end
    end
    return uvAt
end

function P.PaintSkin(entry, pl, layer, knifeView, handleColor)
    local knife, skin = knifeView or entry.knife, entry.skinData
    handleColor = handleColor or skin.handleColor
    local pat = P.Patterns[skin.pattern]
    local size = knife.size

    local parts = P.PatternParts(knife, skin, pl)

    startTarget(paintRT(size), size)
    render.OverrideAlphaWriteEnable(true, true)
    if (pat.image) then
        local tex = patternTexture(pat.image)
        if (not tex) then
            render.OverrideAlphaWriteEnable(false) endTarget()
            return false
        end
        local add, gain = pl.add or skin.add or { 0, 0, 0 }, pl.gain or skin.gain or { 1, 1, 1 }
        local bk = Brightness(skin)
        gain = { gain[1] * bk, gain[2] * bk, gain[3] * bk }
        local plus, minus = {}, {}
        for c = 1, 3 do
            local v = add[c] * bk
            plus[c], minus[c] = math.Clamp(v, 0, 1), math.Clamp(-v, 0, 1)
        end
        render.Clear(plus[1] * 255, plus[2] * 255, plus[3] * 255, 255)
        render.OverrideBlend(true, BLEND_ONE, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
        for _, part in ipairs(parts) do
            patternQuad(drawMat("pat_" .. skin.pattern, tex), size, part.uvAt, gain[1], gain[2], gain[3], part.rect)
        end
        if (minus[1] + minus[2] + minus[3] > 0) then
            local solid = drawMat("solid_white", "color/white")
            solid:SetVector("$color", tintVector(minus[1], minus[2], minus[3]))
            render.OverrideBlend(true, BLEND_ONE, BLEND_ONE, BLENDFUNC_REVERSE_SUBTRACT, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
            drawFull(solid)
        end
        render.OverrideBlend(false)
    else
        local k = (skin.exact and 1 or (pl.bright or 1) * 0.8) * Brightness(skin)
        local r, g, b = colorOf(pl.colors[skin.clearBase and 2 or 1], k)
        render.Clear(r, g, b, skin.clearBase and 0 or 255)
        render.OverrideBlend(true, BLEND_SRC_ALPHA, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD, BLEND_ONE, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD)
        for i = 1, 3 do
            local tex = patternTexture(pat.weights[i])
            if (not tex) then
                render.OverrideBlend(false) render.OverrideAlphaWriteEnable(false) endTarget()
                return false
            end
            local r2, g2, b2 = colorOf(pl.colors[i + 1], k)
            for _, part in ipairs(parts) do
                patternQuad(drawMat("pat_" .. skin.pattern .. i, tex), size, part.uvAt, r2 / 255, g2 / 255, b2 / 255, part.rect)
            end
        end
        render.OverrideBlend(false)
    end
    local fx = skin.effect
    if (fx and P.Effects[fx.kind]) then
        render.OverrideAlphaWriteEnable(true, false)
        P.Effects[fx.kind](knife, skin, pl, size, fx, SysTime())
        render.OverrideAlphaWriteEnable(true, true)
    end
    if (handleColor and knife.handleMask) then
        local ht = patternTexture(knife.handleMask)
        if (ht) then
            local hm = drawMat("handlemask_" .. knife.id, ht)
            local k = Brightness(skin)
            hm:SetVector("$color", tintVector(handleColor[1] * k, handleColor[2] * k, handleColor[3] * k))
            render.OverrideBlend(true, BLEND_SRC_ALPHA, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD, BLEND_ONE, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD)
            drawFull(hm)
            render.OverrideBlend(false)
            hm:SetVector("$color", VECTOR_1_1_1)
        end
    end
    render.OverrideAlphaWriteEnable(true, false)
    render.OverrideBlend(true, BLEND_DST_COLOR, BLEND_SRC_COLOR, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
    drawFull(layer)
    render.OverrideBlend(false)
    render.OverrideAlphaWriteEnable(false)
    endTarget()
    return true
end

local function wearRT(name, size)
    return GetRenderTargetEx("vcpat_wear_" .. name .. "_" .. size, size, size, RT_SIZE_LITERAL, MATERIAL_RT_DEPTH_NONE, 0, 0, IMAGE_FORMAT_RGBA8888)
end

local function WearMask(knife, amount)
    if (not knife.wear or amount <= 0.001) then
        return nil
    end
    local tex = patternTexture(knife.wear)
    if (not tex) then
        return nil
    end
    local size = knife.size
    local order = drawMat("wear_order_" .. knife.id, tex)
    local rts = { wearRT("a", size), wearRT("b", size) }
    local mats = { drawMat("wear_a_" .. size, rts[1]), drawMat("wear_b_" .. size, rts[2]) }
    local solid = drawMat("wear_solid", "color/white")

    startTarget(rts[1], size)
        render.Clear(0, 0, 0, 255)
        render.OverrideAlphaWriteEnable(true, true)
        render.OverrideColorWriteEnable(true, false)
        render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD)
        drawFull(order)
        solid:SetFloat("$alpha", amount)
        render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ONE, BLEND_ONE, BLENDFUNC_REVERSE_SUBTRACT)
        drawFull(solid)
        solid:SetFloat("$alpha", 1)
    endTarget()

    local from = 1
    for step = 1, 5 do
        local to = 3 - from
        startTarget(rts[to], size)
            render.Clear(0, 0, 0, 0)
            render.OverrideAlphaWriteEnable(true, true)
            render.OverrideColorWriteEnable(true, false)
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ONE, BLEND_ONE, BLENDFUNC_ADD)
            drawFull(mats[from])
            drawFull(mats[from])
        endTarget()
        from = to
    end
    render.OverrideColorWriteEnable(false)
    render.OverrideAlphaWriteEnable(false)
    render.OverrideBlend(false)
    return mats[from]
end

local buildBaked

local function drawGrime(knife, grimeAmt)
    local grimeTex = grimeAmt > 0.005 and knife.grime and patternTexture(knife.grime)
    if (not grimeTex) then
        return
    end
    local grime = drawMat("grime_" .. knife.id, grimeTex)
    grime:SetVector("$color", tintVector(grimeAmt, grimeAmt, grimeAmt))
    grime:SetFloat("$alpha", grimeAmt)
    render.OverrideBlend(true, BLEND_DST_COLOR, BLEND_ONE_MINUS_SRC_ALPHA, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
    drawFull(grime)
    grime:SetVector("$color", VECTOR_1_1_1)
    grime:SetFloat("$alpha", 1)
end

buildBaked = function(slot, entry, knife, plain, layer, amount)
    local size = knife.size
    local st = entry.skinTexture and patternTexture(entry.skinTexture) or Material(entry.material):GetTexture("$basetexture")
    if (not st or st:IsError()) then
        return false
    end
    local skin = drawMat("skinbase_" .. entry.id, st)
    local ht = knife.handleMask and patternTexture(knife.handleMask)
    local handle = ht and drawMat("handlemask_" .. knife.id, ht)
    local wearMask = WearMask(knife, amount)

    startTarget(knifeRT(slot.index, size), size)
    render.Clear(0, 0, 0, 255)
        render.OverrideAlphaWriteEnable(true, true)
        render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD)
        drawFull(plain)

        render.OverrideColorWriteEnable(true, false)
        drawFull(layer)
        if (wearMask) then
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_SRC_ALPHA, BLENDFUNC_ADD)
            drawFull(wearMask)
        end
        if (handle) then
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ONE, BLEND_ONE, BLENDFUNC_ADD)
            drawFull(handle)
        end
        render.OverrideColorWriteEnable(false)

        render.OverrideAlphaWriteEnable(true, false)
        render.OverrideBlend(true, BLEND_DST_ALPHA, BLEND_ONE_MINUS_DST_ALPHA, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
        drawFull(skin)

        drawGrime(knife, P.GrimeAmount(slot.wear, entry.skinData))

        render.OverrideAlphaWriteEnable(true, true)
        render.OverrideColorWriteEnable(true, false)
        render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD)
        drawFull(plain)

        render.OverrideColorWriteEnable(false)
        render.OverrideAlphaWriteEnable(false)
        render.OverrideBlend(false)
    endTarget()

    slot.built = SysTime()
    return true
end

local function lerpColors(a, b, t)
    local out = {}
    for i = 1, math.max(#a, #b) do
        local x, y = a[i] or b[i], b[i] or a[i]
        out[i] = { x[1] + (y[1] - x[1]) * t, x[2] + (y[2] - x[2]) * t, x[3] + (y[3] - x[3]) * t }
    end
    return out
end

function P.Animate(pl, skin, now)
    local an = skin.animate
    pl.baseOx, pl.baseOy = pl.ox, pl.oy
    pl.ox = (pl.ox + now * an.drift) % 1
    pl.oy = pl.oy + math.sin(now * 0.7) * an.sway
    if (pl.slide) then
        pl.slide = pl.slide + math.sin(now * 0.5) * an.sway
    end
    if (an.spin) then
        pl.rot = pl.rot + now * an.spin
    end
    if (an.flow) then
        pl.slide = (pl.slide or 0) + (now % 3600) * an.flow
    end
    if (an.colorSets) then
        local sets = an.colorSets
        local f = (now / (an.setTime or 6)) % #sets
        local i = math.floor(f)
        local t = f - i
        t = t * t * (3 - 2 * t)
        pl.colors = lerpColors(sets[i + 1], sets[(i + 1) % #sets + 1], t)
    end
    if (an.pulse) then
        local k = 1 + math.sin(now * an.pulse.speed) * an.pulse.amount
        local out = {}
        for i, c in ipairs(pl.colors) do
            out[i] = { math.min(c[1] * k, 1), math.min(c[2] * k, 1), math.min(c[3] * k, 1) }
        end
        pl.colors = out
    end
    local list = an.phases
    if (list and #list > 0) then
        local f = (now / an.phaseTime) % #list
        local i = math.floor(f)
        local a = P.Skins[list[i + 1]]
        local b = P.Skins[list[(i + 1) % #list + 1]]
        local t = f - i
        t = t * t * (3 - 2 * t)
        if (a and b and a.colors and b.colors) then
            pl.colors = lerpColors(a.colors, b.colors, t)
            pl.label = (t < 0.5 and a or b).name
        end
    end
    return pl
end

local function build(slot)
    local entry, seed = slot.entry, slot.seed
    local amount = P.WearAmount(slot.wear, entry.skinData, entry.knife)
    local knife = entry.knife
    local solidHandle = knife.solidHandle and knife.solidHandle[entry.skinData.id]
    if (knife.hydro and (entry.skinData.handleFromSkin or solidHandle)) then
        knife.hydroView = knife.hydroView or setmetatable({ id = knife.id .. "_hydro", layer = knife.hydro.layer, handleMask = knife.hydro.handleMask }, { __index = knife })
        knife = knife.hydroView
    end
    local size = knife.size
    local layerTex = patternTexture(knife.layer)
    if (not layerTex) then
        return false
    end
    local pl = P.Placement(entry.skinData, seed)
    if (entry.skinData.animate) then
        P.Animate(pl, entry.skinData, SysTime())
    end
    local plain = drawMat("plain_" .. knife.id, Material(knife.texture):GetTexture("$basetexture"))
    local skinBase, handleMask
    local paintHandle = (entry.skinData.paintHandle or entry.paintHandle or solidHandle) and knife.handleMask and patternTexture(knife.handleMask)
    paintHandle = paintHandle and drawMat("handlemask_" .. knife.id, paintHandle)
    if (entry.skinData.handleFromSkin) then
        local st = entry.handleTexture and patternTexture(entry.handleTexture) or Material(entry.material):GetTexture("$basetexture")
        local ht = knife.handleMask and patternTexture(knife.handleMask)
        if (st and not st:IsError()) then
            skinBase = drawMat("skinbase_" .. entry.id, st)
            handleMask = ht and drawMat("handlemask_" .. knife.id, ht)
        end
    end
    local layer = drawMat("layer_" .. knife.id, layerTex)
    if (entry.skinData.baked) then
        return buildBaked(slot, entry, knife, plain, layer, amount)
    end
    local paint = drawMat("paint_" .. size, paintRT(size))
    if (not P.PaintSkin(entry, pl, layer, knife, solidHandle)) then
        return false
    end
    local wearMask = WearMask(knife, amount)

    startTarget(knifeRT(slot.index, size), size)
    render.Clear(0, 0, 0, 255)

        render.OverrideAlphaWriteEnable(true, true)
        render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD)
        drawFull(plain)

        if (skinBase) then
            if (handleMask) then
                render.OverrideColorWriteEnable(true, false)
                render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD)
                drawFull(handleMask)
                render.OverrideColorWriteEnable(false)
                render.OverrideAlphaWriteEnable(true, false)
                render.OverrideBlend(true, BLEND_DST_ALPHA, BLEND_ONE_MINUS_DST_ALPHA, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
                drawFull(skinBase)
                render.OverrideAlphaWriteEnable(true, true)
            else
                render.OverrideAlphaWriteEnable(true, false)
                drawFull(skinBase)
                render.OverrideAlphaWriteEnable(true, true)
            end
            render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD)
        end

        render.OverrideColorWriteEnable(true, false)
        drawFull(layer)
        if (paintHandle) then
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ONE, BLEND_ONE, BLENDFUNC_ADD)
            drawFull(paintHandle)
        end

        render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ZERO, BLEND_SRC_ALPHA, BLENDFUNC_ADD)
        drawFull(paint)

        if (wearMask) then
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_SRC_ALPHA, BLENDFUNC_ADD)
            drawFull(wearMask)
        end
        render.OverrideColorWriteEnable(false)

        render.OverrideAlphaWriteEnable(true, false)
        render.OverrideBlend(true, BLEND_DST_ALPHA, BLEND_ONE_MINUS_DST_ALPHA, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
        drawFull(paint)

        local aoTex = knife.ao and patternTexture(knife.ao)
        if (aoTex) then
            render.OverrideBlend(true, BLEND_DST_COLOR, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD)
            drawFull(drawMat("ao_" .. knife.id, aoTex))
        end

        drawGrime(knife, P.GrimeAmount(slot.wear, entry.skinData))

        render.OverrideAlphaWriteEnable(true, true)
        render.OverrideColorWriteEnable(true, false)
        local metalLayer = entry.skinData.metalLayer
        local metalTex = metalLayer and patternTexture(P.Patterns[entry.skinData.pattern].weights[metalLayer])
        if (metalTex) then
            local stone = entry.skinData.stoneShine or 0.5
            local boost = math.min((1 - stone) / stone, 1)
            local solid = drawMat("solid_white", "color/white")
            solid:SetFloat("$alpha", stone)
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_SRC_ALPHA, BLENDFUNC_ADD)
            drawFull(solid)
            solid:SetFloat("$alpha", 1)
            local metalMat = drawMat("metal_" .. entry.skinData.pattern, metalTex)
            metalMat:SetFloat("$alpha", boost)
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_DST_ALPHA, BLEND_ONE, BLENDFUNC_ADD)
            local parts = P.PatternParts(knife, entry.skinData, pl)
            for _, part in ipairs(parts) do
                patternQuad(metalMat, size, part.uvAt, 1, 1, 1, part.rect)
            end
            metalMat:SetFloat("$alpha", 1)
            local sparkleTex = entry.skinData.sparkle and patternTexture(MAT .. "cs2_gem_sparkle")
            if (sparkleTex) then
                local sparkleMat = drawMat("gem_sparkle", sparkleTex)
                sparkleMat:SetFloat("$alpha", boost)
                for _, part in ipairs(parts) do
                    patternQuad(sparkleMat, size, part.uvAt, 1, 1, 1, part.rect)
                end
                sparkleMat:SetFloat("$alpha", 1)
            end
        end
        local finish = (not knife.plainFinish) and P.Finish(entry.skinData) or nil
        if (finish) then
            local solid = drawMat("solid_white", "color/white")
            solid:SetFloat("$alpha", finish.shine * (knife.shineScale or 1))
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ZERO, BLEND_SRC_ALPHA, BLENDFUNC_ADD)
            drawFull(solid)
            solid:SetFloat("$alpha", 1)
            render.OverrideBlend(true, BLEND_ZERO, BLEND_ONE, BLENDFUNC_ADD, BLEND_ONE_MINUS_DST_ALPHA, BLEND_ONE, BLENDFUNC_ADD)
            drawFull(plain)
        else
            render.OverrideBlend(true, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD, BLEND_ONE, BLEND_ZERO, BLENDFUNC_ADD)
            drawFull(plain)
        end

        render.OverrideColorWriteEnable(false)
        render.OverrideAlphaWriteEnable(false)
        render.OverrideBlend(false)
    endTarget()

    slot.built = SysTime()
    return true
end

local function keyFor(entry, seed, wear)
    wear = tonumber(wear) or -1
    if (wear >= 0) then
        wear = math.Round(math.Clamp(wear, 0, 1), 2)
    else
        wear = -1
    end
    return entry.class .. ":" .. seed .. ":" .. wear, wear
end

local buildHooked = false
local buildPatterns

function P.GetMaterial(entry, seed, wear)
    if (not buildHooked) then
        hook.Add("PreRender", "CSGOKnives:PatternsBuild", buildPatterns)
        buildHooked = true
    end

    if (entry and entry.skinData and entry.skinData.baked) then
        if ((tonumber(wear) or -1) < 0) then
            wear = 0
        end
        seed = 0
    end
    if (entry and entry.fallbackSeed and (not seed or seed < 0)) then
        seed = entry.fallbackSeed
    end
    if (not entry or not seed or seed < 0) then
        return nil
    end
    if (entry.skinData and entry.skinData.pick) then
        entry = P.Resolve(entry, seed)
    end
    local key
    key, wear = keyFor(entry, seed, wear)
    local slot = byKey[key]
    if (slot and slot.built) then
        slot.used = SysTime()
        return slot.material
    end
    if (not slot) then
        queue[key] = { entry = entry, seed = seed, wear = wear }
    end
    return nil
end

function P.TakeSlot(key, entry, seed, wear)
    local pick
    for i = 1, POOL do
        local s = slots[i]
        if (not s) then
            pick = i
            break
        end
        if (not pick or (slots[pick] and s.used < slots[pick].used)) then
            pick = i
        end
    end
    local old = slots[pick]
    if (old) then
        byKey[old.key] = nil
    end
    local s = { index = pick, key = key, entry = entry, seed = seed, wear = wear, used = SysTime() }
    s.material = slotMaterial(pick, entry)
    slots[pick] = s
    byKey[key] = s
    return s
end

cvars.AddChangeCallback("csgo_knives_pattern_pearl", function()
    for i = 1, POOL do
        local s = slots[i]
        if (s) then
            s.material = slotMaterial(i, s.entry)
        end
    end
end, "CSGOKnives:PatternsPearl")
cvars.AddChangeCallback("csgo_knives_pattern_gloss", function()
    for i = 1, POOL do
        local s = slots[i]
        if (s) then
            s.material = slotMaterial(i, s.entry)
        end
    end
end, "CSGOKnives:PatternsGloss")


-- Builds queued pattern textures and refreshes recently used ones; only hooked while patterns are in use
buildPatterns = function()
    local n = 0
    for key, q in pairs(queue) do
        queue[key] = nil
        local s = byKey[key] or P.TakeSlot(key, q.entry, q.seed, q.wear)
        if (s.material) then
            build(s)
        end
        n = n + 1
        if (n >= 1) then
            break
        end
    end
    local now = SysTime()
    for i = 1, POOL do
        local s = slots[i]
        if (s and s.built and now - s.built > 5 and now - s.used < 10) then
            build(s)
            break
        end
    end
    for i = 1, POOL do
        local s = slots[i]
        local an = s and s.built and s.entry.skinData.animate
        if (an and now - s.used < 1 and now - s.built >= 1 / an.fps) then
            build(s)
        end
    end

    if (next(queue) == nil) then
        local busy = false
        for k = 1, POOL do
            local s = slots[k]
            if (s and now - s.used < 10) then
                busy = true
                break
            end
        end

        if (not busy) then
            hook.Remove("PreRender", "CSGOKnives:PatternsBuild")
            buildHooked = false
        end
    end
end

local debugShow, debugMat = false, nil
local function drawPatternDebug()
    local newest
    for i = 1, POOL do
        local s = slots[i]
        if (s and s.built and (not newest or s.used > newest.used)) then
            newest = s
        end
    end
    if (not newest) then
        return
    end
    local size = newest.entry.knife.size
    debugMat = debugMat or CreateMaterial("vcpat_debug_view", "UnlitGeneric", { ["$basetexture"] = "color/white", ["$ignorez"] = "1" })
    debugMat:SetTexture("$basetexture", knifeRT(newest.index, size))
    local m = debugMat
    local w = math.min(ScrH() - 80, 768)
    surface.SetDrawColor(255, 255, 255, 255)
    surface.SetMaterial(m)
    surface.DrawTexturedRect(20, 60, w, w)
    surface.SetDrawColor(255, 255, 0, 255)
    surface.DrawOutlinedRect(20, 60, w, w, 2)
    draw.SimpleTextOutlined(newest.entry.class .. "  #" .. newest.seed .. "  wear " .. tostring(newest.wear) .. " (" .. math.Round(P.WearAmount(newest.wear, newest.entry.skinData, newest.entry.knife) * 100) .. "% worn, " .. math.Round(P.GrimeAmount(newest.wear, newest.entry.skinData) * 100) .. "% rust)  (built texture, " .. size .. "x" .. size .. ")", "DermaDefaultBold", 24, 40, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP, 1, color_black)
end

concommand.Add("csgo_knives_pattern_debug", function()
    debugShow = not debugShow

    if (debugShow) then
        hook.Add("HUDPaint", "CSGOKnives:PatternsDebug", drawPatternDebug)
    else
        hook.Remove("HUDPaint", "CSGOKnives:PatternsDebug")
    end

    print("CS:GO knife pattern texture debug " .. (debugShow and "on" or "off"))
end)

function P.SlotIndexes(ent, entry)
    local model = ENTITY.GetModel(ent)
    if (not model) then
        return {}
    end
    ent.VCPatIdx = ent.VCPatIdx or {}
    local key = model .. "|" .. entry.class
    if (ent.VCPatIdx[key]) then
        return ent.VCPatIdx[key]
    end
    local want = { [entry.material] = true, [entry.knife.texture] = true }
    local list = {}
    for i, m in ipairs(ENTITY.GetMaterials(ent) or {}) do
        local n = string.lower(string.gsub(m, "\\", "/"))
        if (want[n]) then
            list[#list + 1] = i - 1
        end
    end
    if (#list == 0) then
        list[1] = 0
    end
    ent.VCPatIdx[key] = list
    return list
end

local function apply(ent, entry, mat)
    if (mat) then
        local name = "!" .. mat:GetName()
        for _, i in ipairs(P.SlotIndexes(ent, entry)) do
            ENTITY.SetSubMaterial(ent, i, name)
        end
        ent.VCPatSet = true
    elseif (ent.VCPatSet) then
        ENTITY.SetSubMaterial(ent)
        ent.VCPatSet = nil
    end
end

function P.ApplyTo(ent, class, seed, wear)
    if (not IsValid(ent)) then
        return
    end
    local entry = P.Classes[class]
    if (not entry) then
        return
    end
    seed = tonumber(seed) or -1
    apply(ent, entry, P.GetMaterial(entry, math.floor(seed), wear))
end

function P.WearFor(wep)
    local w = ENTITY.GetNWFloat(wep, "WearRating", -1)
    if (w < 0 and wep.GetNW2Var) then
        w = tonumber(ENTITY.GetNW2Var(wep, "WearRating", -1)) or -1
    end
    if (w < 0) then
        w = tonumber(ENTITY.GetNWString(wep, "WearRating", "")) or -1
    end
    return w
end

function P.SeedFor(wep)
    local seed = ENTITY.GetNWInt(wep, "PatternSeed", -1)
    if (seed < 0) then
        seed = math.floor(ENTITY.GetNWFloat(wep, "PatternSeed", -1))
    end
    if (seed < 0 and wep.GetNW2Var) then
        seed = tonumber(ENTITY.GetNW2Var(wep, "PatternSeed", -1)) or -1
    end
    if (seed < 0) then
        seed = tonumber(ENTITY.GetNWString(wep, "PatternSeed", "")) or -1
    end
    if (seed < 0) then
        local entry = P.Classes[ENTITY.GetClass(wep)]
        if (entry and entry.fallbackSeed) then
            seed = (ENTITY.EntIndex(wep) * 7919 + 13) % 1000
        end
    end
    return math.floor(seed)
end

function P.HookKnife(wep)
    if (wep.VCPatHooked) then
        return
    end
    local entry = P.Classes[ENTITY.GetClass(wep)]
    if (not entry) then
        return
    end
    wep.VCPatHooked = true

    local drawWorld = wep.DrawWorldModel
    wep.DrawWorldModel = function(self, ...)
        apply(self, entry, P.GetMaterial(entry, P.SeedFor(self), P.WearFor(self)))
        if (drawWorld) then
            return drawWorld(self, ...)
        end
        self:DrawModel()
    end

    local preVM = wep.PreDrawViewModel
    wep.PreDrawViewModel = function(self, vm, weapon, ply)
        local r
        if (preVM) then
            r = preVM(self, vm, weapon, ply)
        end
        if (IsValid(vm)) then
            apply(vm, entry, P.GetMaterial(entry, P.SeedFor(self), P.WearFor(self)))
            hook.Add("PreDrawViewModel", "CSGOKnives:PatternsReset", P.ResetViewModelPattern)
        end
        return r
    end
end

-- Clears a patterned viewmodel once a non-knife weapon is drawn; only hooked after a knife patterned it
function P.ResetViewModelPattern(vm, ply, wep)
    if (IsValid(wep) and wep.VCPatHooked) then
        return
    end

    if (IsValid(vm) and vm.VCPatSet) then
        ENTITY.SetSubMaterial(vm)
        vm.VCPatSet = nil
    end

    hook.Remove("PreDrawViewModel", "CSGOKnives:PatternsReset")
end

-- Knives get their pattern drawing hooked as they are created; the class is set a tick after creation
hook.Add("OnEntityCreated", "CSGOKnives:PatternsHook", function(ent)
    timer.Simple(0, function()
        if (IsValid(ent) and P.Classes[ENTITY.GetClass(ent)]) then
            P.HookKnife(ent)
        end
    end)
end)

for _, ent in ents.Iterator() do
    if (P.Classes[ENTITY.GetClass(ent)]) then
        P.HookKnife(ent)
    end
end

function P.GetTexture(entry, seed, wear)
    if (entry and entry.skinData and entry.skinData.baked) then
        seed = 0
    end
    if (entry and entry.skinData and entry.skinData.pick) then
        entry = P.Resolve(entry, seed)
    end
    if (not P.GetMaterial(entry, seed, wear)) then
        return nil
    end
    local slot = byKey[(keyFor(entry, seed, wear))]
    return slot and knifeRT(slot.index, entry.knife.size)
end

function P.Unqueue(entry, seed, wear)
    if (entry and seed) then
        queue[(keyFor(entry, seed, wear))] = nil
    end
end

local srcMats = {}
local function srcMat(path)
    if (srcMats[path] != nil) then
        return srcMats[path] or nil
    end
    local tex = patternTexture(path)
    if (not tex) then
        srcMats[path] = false
        return nil
    end
    local m = CreateMaterial("vcpat_src_" .. string.gsub(path, "[^%w]", "_"), "UnlitGeneric", {
        ["$basetexture"] = "color/white", ["$translucent"] = "1", ["$vertexcolor"] = "1", ["$vertexalpha"] = "1",
    })
    m:SetTexture("$basetexture", tex)
    srcMats[path] = m
    return m
end

function P.DrawPatternSource(entry, seed, px, py, pw, ph)
    if (entry.skinData.pick) then
        entry = P.Resolve(entry, seed)
    end
    local skin, knife = entry.skinData, entry.knife
    if (skin.baked or not skin.pattern) then
        draw.SimpleText("This skin has no pattern (wear only)", "DermaLarge", px + pw / 2, py + ph / 2, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        return
    end
    local pat = P.Patterns[skin.pattern]
    local pl = P.Placement(skin, seed)
    local uvAt = P.MakeUV(knife, skin, pl)
    local size = knife.size
    local c = knife.viewCrop or { 0, 0, 1, 1 }
    local bx0, by0, bx1, by1 = c[1] * size, c[2] * size, c[3] * size, c[4] * size
    local cu, cv = uvAt(knife.centre[1], knife.centre[2])

    local R = 0.6
    for _, pt in ipairs({ { bx0, by0 }, { bx1, by0 }, { bx1, by1 }, { bx0, by1 } }) do
        local u, v = uvAt(pt[1], pt[2])
        R = math.max(R, math.abs(u - cu) * 1.25, math.abs(v - cv) * 1.25)
    end
    local side = math.min(pw, ph) - 20
    local ox, oy = px + (pw - side) / 2, py + (ph - side) / 2
    local u0, v0 = cu - R, cv - R
    local function toPx(u, v) return ox + (u - u0) / (2 * R) * side, oy + (v - v0) / (2 * R) * side end

    if (pat.image) then
        local m = srcMat(pat.image)
        local g = skin.gain or { 1, 1, 1 }
        if (m) then
            surface.SetMaterial(m)
            surface.SetDrawColor(math.Clamp(g[1] * 255, 0, 255), math.Clamp(g[2] * 255, 0, 255), math.Clamp(g[3] * 255, 0, 255), 255)
            surface.DrawTexturedRectUV(ox, oy, side, side, u0, v0, u0 + 2 * R, v0 + 2 * R)
        end
    else
        local k = (skin.exact and 1 or (pl.bright or 1) * 0.8) * Brightness(skin)
        local r, g, b = colorOf(pl.colors[1], k)
        surface.SetDrawColor(r, g, b, 255)
        surface.DrawRect(ox, oy, side, side)
        for i = 1, 3 do
            local m = srcMat(pat.weights[i])
            if (m) then
                local r2, g2, b2 = colorOf(pl.colors[i + 1], k)
                surface.SetMaterial(m)
                surface.SetDrawColor(r2, g2, b2, 255)
                surface.DrawTexturedRectUV(ox, oy, side, side, u0, v0, u0 + 2 * R, v0 + 2 * R)
            end
        end
    end

    surface.SetDrawColor(0, 0, 0, 120)
    for t = math.floor(u0), math.ceil(u0 + 2 * R) do
        local x = toPx(t, v0)
        if (x >= ox and x <= ox + side) then
            surface.DrawLine(x, oy, x, oy + side)
        end
    end
    for t = math.floor(v0), math.ceil(v0 + 2 * R) do
        local _, y = toPx(u0, t)
        if (y >= oy and y <= oy + side) then
            surface.DrawLine(ox, y, ox + side, y)
        end
    end

    local function quad(x0, y0, x1, y1, col)
        local pts = {}
        for _, p in ipairs({ { x0, y0 }, { x1, y0 }, { x1, y1 }, { x0, y1 } }) do
            pts[#pts + 1] = { toPx(uvAt(p[1], p[2])) }
        end
        surface.SetDrawColor(col)
        for i = 1, 4 do
            local a, b = pts[i], pts[i % 4 + 1]
            for o = -1, 1 do
                surface.DrawLine(a[1] + o, a[2], b[1] + o, b[2])
            end
        end
    end
    quad(0, 0, size, size, COLOR_A0A0A0C8)
    quad(bx0, by0, bx1, by1, COLOR_FFFFFF)

    local cx, cy = toPx(cu, cv)
    local d = knife.fadeDir or { -1, 0 }
    local tx, ty = toPx(uvAt(knife.centre[1] + d[1] * size * 0.35, knife.centre[2] + d[2] * size * 0.35))
    surface.SetDrawColor(255, 220, 80, 255)
    for o = -1, 1 do
        surface.DrawLine(cx + o, cy, tx + o, ty)
    end
    draw.RoundedBox(4, cx - 4, cy - 4, 8, 8, COLOR_FFDC50)
    draw.SimpleText("tip", "DermaDefaultBold", tx, ty - 10, COLOR_FFDC50, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

    local lines = {
        string.format("%s  #%d   pattern: %s   scale %.2f", skin.name or skin.id, seed, skin.pattern, pl.scale or 1),
        string.format("rotation %.1f deg   offset x %.3f  y %.3f%s", pl.rot or 0, pl.ox or 0, pl.oy or 0, pl.slide and string.format("   slide along blade %.3f", pl.slide) or ""),
        "white = blade   grey = whole knife texture   yellow = centre -> tip   dark lines = pattern tile edges",
    }
    if (skin.roll == "fade") then
        lines[2] = string.format("fade %.3f  (the colour ramp runs along the blade)", pl.fade or 0)
    end
    for i, l in ipairs(lines) do
        draw.SimpleTextOutlined(l, "DermaDefaultBold", px + 10, py + 8 + (i - 1) * 16, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP, 1, color_black)
    end
end

P.KeyFor = keyFor
