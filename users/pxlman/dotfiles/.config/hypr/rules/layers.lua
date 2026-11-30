-- ========================================
-- LAYER RULES
-- Layer-specific visual effects and behavior
-- ========================================

-- ========================================
-- APPLICATION LAUNCHER (WOFI)
-- ========================================
hl.layer_rule({
    name = "wofi",
    match = { namespace = "wofi" },
    blur = true,
    xray = false,
    dim_around = true,
    ignore_alpha = 0,
})

-- ========================================
-- AGENTRIX (COMMENTED)
-- ========================================
-- hl.layer_rule({
--     name = "hourglass-hud",
--     match = { namespace = "hourglass-hud" },
--     blur = true,
--     xray = false,
--     dim_around = true,
--     ignore_alpha = 0,
-- })

-- ========================================
-- STATUS BAR (WAYBAR)
-- ========================================
hl.layer_rule({
    name = "waybar",
    match = { namespace = "waybar" },
    blur = true,
    xray = false,
    ignore_alpha = 0,
})

-- ========================================
-- WINDOW SWITCHER (HYPRSWITCH)
-- ========================================
hl.layer_rule({
    name = "hyprswitch",
    match = { namespace = "hyprswitch" },
    no_anim = true,
})

-- ========================================
-- NOTIFICATIONS
-- ========================================
hl.layer_rule({
    name = "notifications",
    match = { namespace = "notifications" },
    xray = false,
    blur = true,
    no_anim = true,
    ignore_alpha = 0,
})

-- ========================================
-- SYSTEM DIALOGS
-- ========================================
hl.layer_rule({
    name = "logout-dialog",
    match = { namespace = "logout_dialog" },
    blur = true,
})

-- ========================================
-- ADDITIONAL LAYER RULES (COMMENTED)
-- ========================================
-- hl.layer_rule({ match = { namespace = "rofi" }, blur = true, dim_around = true, ignore_alpha = 0 })
-- hl.layer_rule({ match = { namespace = "swaync-notification-window" }, blur = true, ignore_alpha = 0 })
