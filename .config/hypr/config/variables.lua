hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 4,
        border_size = 2,

        col = {
            active_border   = { colors = {"rgba(fe8019ff)", "rgba(d3869bff)"}, angle = 45 },
            inactive_border = "rgba(504945ff)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "master",
    },

    decoration = {
        rounding       = 4,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        blur = {
            enabled   = true,
            size      = 1,
            passes    = 1,
            vibrancy  = 0.1696,
        },

        shadow = {
            enabled      = false,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },
    },

    animations = {
        enabled = false,
    },

    input = {
        kb_layout  = "us,fr,us",
        kb_variant = "true-dvorak,,",
        kb_model   = "",
        kb_options = "ctrl:nocaps",
        kb_rules   = "",

        follow_mouse = 2,
        sensitivity = 0,
        accel_profile = "flat",
        repeat_rate = 25,
        repeat_delay = 200,

        touchpad = {
            natural_scroll = false,
            disable_while_typing = true,
        },
    },

    cursor = {
        hide_on_touch       = true,
        inactive_timeout    = 10,
        no_hardware_cursors = 1,
    },

    ecosystem = {
        no_update_news  = true,
        no_donation_nag = true,
        enforce_permissions = false
    },

    render = {
        direct_scanout = 0,
    },

    binds = {
        allow_workspace_cycles = true,
    },

    misc = {
        force_default_wallpaper         = 0,
        disable_hyprland_logo           = true,
        animate_mouse_windowdragging    = true,
        enable_swallow                  = true,
        swallow_regex                   = "^(foot)$",
        swallow_exception_regex         = "^(wev)$",
    },

    dwindle = {
        preserve_split  = true,
        force_split     = 2,
    },

    master = {
        mfact       = 0.5,
        orientation = "left",
    },

    scrolling = {
        fullscreen_on_one_column = true,
    }
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- TODO: Test workspace rules
-- hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1", default = true })
-- hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1", default = true })
-- hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1", default = true })
-- hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1", default = true })
-- hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1", default = true })
-- hl.workspace_rule({ workspace = "2", layout = "scrolling" })

hl.window_rule({
    name    = "foot-opacity",
    match   = { class = "foot", fullscreen_state_client = 0 },
    opacity = "0.85",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })
