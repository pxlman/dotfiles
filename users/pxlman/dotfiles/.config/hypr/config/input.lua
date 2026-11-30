-- ========================================
-- INPUT CONFIGURATION
-- Keyboard, mouse, and touchpad settings
-- ========================================

-- ========================================
-- KEYBOARD SETTINGS
-- ========================================
hl.config({
    input = {
        kb_layout = "us,ara",
        kb_variant = "",
        kb_model = "",
        kb_options = "grp:alt_space_toggle",
        kb_rules = "",
        follow_mouse = 2,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            scroll_factor = 2,
        },
    },

    -- ========================================
    -- BIND SETTINGS
    -- ========================================
    binds = {
        scroll_event_delay = 0,
        hide_special_on_workspace_change = true,
    },
})

-- ========================================
-- GESTURES
-- ========================================
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "up", action = "special", workspace_name = "magic" })

-- ========================================
-- DEVICE-SPECIFIC SETTINGS
-- ========================================
hl.device({
    name = "asup1200:00-093a:2007-touchpad",
    sensitivity = 0,
    natural_scroll = true,
    scroll_factor = 1,
})
