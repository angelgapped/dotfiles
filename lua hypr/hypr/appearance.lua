-- ============================================================
-- General
-- ============================================================

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 1,

        col = {
            active_border = {
                colors = {
                    "rgba(ffffffff)",
                    "rgba(78788cff)",
                },
                angle = 45,
            },
            inactive_border = "rgba(595959aa)",
        },

        resize_on_border = true,
        allow_tearing = true,
        layout = "dwindle",
    },

    render = {
        cm_auto_hdr = 0,
    },
})

-- ============================================================
-- Decoration
-- ============================================================

hl.config({
    decoration = {
        rounding = 10,
        rounding_power = 2,

        shadow = {
            enabled = false,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size = 4,
            passes = 1,
            vibrancy = 0.1696,
            ignore_opacity = false,
            popups = true,
        },
    },
})


-- ============================================================
-- Animations
-- ============================================================

hl.config({
    animations = {
        enabled = true,
    },
})


-- ============================================================
-- Bézier curves
-- ============================================================

hl.curve("wind", {
    type = "bezier",
    points = {
        { 0.05, 0.9 },
        { 0.1, 1.05 },
    },
})

hl.curve("winIn", {
    type = "bezier",
    points = {
        { 0.1, 1.1 },
        { 0.1, 1.1 },
    },
})

hl.curve("winOut", {
    type = "bezier",
    points = {
        { 0.3, -0.3 },
        { 0, 1 },
    },
})

hl.curve("liner", {
    type = "bezier",
    points = {
        { 1, 1 },
        { 1, 1 },
    },
})

hl.curve("md3_standard", {
    type = "bezier",
    points = {
        { 0.2, 0 },
        { 0, 1 },
    },
})

hl.curve("md3_decel", {
    type = "bezier",
    points = {
        { 0.05, 0.7 },
        { 0.1, 1 },
    },
})

hl.curve("md3_accel", {
    type = "bezier",
    points = {
        { 0.3, 0 },
        { 0.8, 0.15 },
    },
})

hl.curve("overshot", {
    type = "bezier",
    points = {
        { 0.05, 0.9 },
        { 0.1, 1.1 },
    },
})

hl.curve("crazyshot", {
    type = "bezier",
    points = {
        { 0.1, 1.5 },
        { 0.76, 0.92 },
    },
})

hl.curve("hyprnostretch", {
    type = "bezier",
    points = {
        { 0.05, 0.9 },
        { 0.1, 1.0 },
    },
})

hl.curve("menu_decel", {
    type = "bezier",
    points = {
        { 0.1, 1 },
        { 0, 1 },
    },
})

hl.curve("menu_accel", {
    type = "bezier",
    points = {
        { 0.38, 0.04 },
        { 1, 0.07 },
    },
})

hl.curve("easeInOutCirc", {
    type = "bezier",
    points = {
        { 0.85, 0 },
        { 0.15, 1 },
    },
})

hl.curve("easeOutCirc", {
    type = "bezier",
    points = {
        { 0, 0.55 },
        { 0.45, 1 },
    },
})

hl.curve("easeOutExpo", {
    type = "bezier",
    points = {
        { 0.16, 1 },
        { 0.3, 1 },
    },
})

hl.curve("softAcDecel", {
    type = "bezier",
    points = {
        { 0.26, 0.26 },
        { 0.15, 1 },
    },
})

hl.curve("md2", {
    type = "bezier",
    points = {
        { 0.4, 0 },
        { 0.2, 1 },
    },
})


-- ============================================================
-- Active animation rules
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 1,
    bezier = "liner",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 30,
    bezier = "liner",
    style = "loop",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "wind",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "winIn",
    style = "slide",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "winOut",
    style = "slide",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "wind",
    style = "slide",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 3,
    bezier = "menu_decel",
    style = "slide",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.6,
    bezier = "menu_accel",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 2,
    bezier = "menu_decel",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 4.5,
    bezier = "menu_accel",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    bezier = "menu_decel",
    style = "slide",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 5,
    bezier = "wind",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
    style = "slidefadevert 15%",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 3,
    bezier = "md3_decel",
    style = "slidevert",
})


-- ============================================================
-- Master layout
-- ============================================================

hl.config({
    master = {
        new_status = "master",
    },
})


-- ============================================================
-- Misc
-- ============================================================

hl.config({
    misc = {
        force_default_wallpaper = -1,
        disable_hyprland_logo = false,
    },
})
