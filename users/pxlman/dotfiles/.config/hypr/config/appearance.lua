-- ========================================
-- APPEARANCE CONFIGURATION
-- Visual styling and effects
-- ========================================

local vars = require("config.variables")

hl.config({
    -- ========================================
    -- GENERAL APPEARANCE
    -- ========================================
    general = {
        border_size = vars.borderSize,
        gaps_in = vars.gapsIn,
        gaps_out = vars.gapsOut,
        resize_on_border = true,
        no_focus_fallback = true,
        allow_tearing = true,
        layout = "master",

        snap = {
            enabled = true,
        },
    },

    -- ========================================
    -- CURSOR SETTINGS
    -- ========================================
    cursor = {
        hide_on_key_press = true,
        inactive_timeout = 4,
        warp_on_toggle_special = 1,
        no_warps = true, -- To disable moving mouse to the active window
        -- zoom_factor = 1.1
    },

    -- ========================================
    -- DECORATION & VISUAL EFFECTS
    -- ========================================
    decoration = {
        rounding = vars.rounding,
        rounding_power = 6,
        active_opacity = vars.opacityActive,
        inactive_opacity = vars.opacityInactive,
        dim_special = vars.opacitySpecial,

        shadow = {
            enabled = false,
            range = 0,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },

        blur = {
            enabled = true,
            size = 6,
            noise = 0.03,
            passes = 2,
            new_optimizations = true,
            vibrancy = 0,
            xray = false, -- was true
            special = false,
            popups = true,
            input_methods = true,
            input_methods_ignorealpha = 0.8,
            -- "blurls" was removed; layer blur is handled in rules/layers.lua
        },
    },

    -- ========================================
    -- MISCELLANEOUS VISUAL SETTINGS
    -- ========================================
    misc = {
        force_default_wallpaper = 0,
        font_family = vars.fontFamily,
        vrr = 0,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        animate_manual_resizes = true,   -- was false
        animate_mouse_windowdragging = true, -- was false
        enable_swallow = false, -- set true to enable terminal swallowing
        swallow_regex = "(kitty|allacritty|Alacritty)",
        allow_session_lock_restore = true,
        initial_workspace_tracking = false,
        focus_on_activate = true,
        -- misc:new_window_takes_over_fullscreen was removed upstream.
    },

    -- "misc:vfr" moved to the debug category
    debug = {
        vfr = true,
    },
})
