-- ========================================
-- OPACITY WINDOW RULES
-- Transparency settings for applications
-- ========================================

local vars = require("config.variables")

local floatOpacity = vars.opacityFloat .. " " .. vars.opacityFloat
local activeOpacity = vars.opacityActive .. " " .. vars.opacityFloat

-- ========================================
-- SYSTEM APPLICATIONS
-- ========================================
hl.window_rule({
    name = "opacity-notifications",
    match = { class = "^(Dunst)$" },
    opacity = floatOpacity,
})

hl.window_rule({
    name = "opacity-hyprswitch",
    match = { class = "^(hyprswitch)$" },
    opacity = floatOpacity,
})

-- ========================================
-- FILE MANAGERS
-- ========================================
hl.window_rule({
    name = "opacity-thunar",
    match = { class = "^(thunar)$" },
    opacity = floatOpacity,
})

-- ========================================
-- DEVELOPMENT TOOLS
-- ========================================
hl.window_rule({
    name = "opacity-development-tools",
    match = { class = "^(code|cursor|kiro-url-handler)$" },
    opacity = floatOpacity,
})

-- ========================================
-- TERMINAL APPLICATIONS
-- ========================================
hl.window_rule({
    name = "opacity-nvim",
    match = { title = "^(nvim.*)$" },
    opacity = activeOpacity,
})

hl.window_rule({
    name = "opacity-shells",
    match = { title = "^([(zsh)(bash)(sh)(fish)]*)$" },
    opacity = floatOpacity,
})

-- ========================================
-- UTILITIES
-- ========================================
hl.window_rule({
    name = "opacity-balena-etcher",
    match = { class = "^(balenaEtcher)$" },
    opacity = floatOpacity,
})

-- ========================================
-- CUSTOM OPACITY EXAMPLES (COMMENTED)
-- ========================================
-- hl.window_rule({ match = { class = "^(firefox)$" },  opacity = "0.95 0.95" })
-- hl.window_rule({ match = { class = "^(discord)$" },  opacity = "0.85 0.85" })
-- hl.window_rule({ match = { class = "^(spotify)$" },  opacity = "0.90 0.90" })

-- ========================================
-- GROMIT-MPX (SCREEN ANNOTATION TOOL)
-- ========================================
hl.window_rule({
    name = "gromit-mpx",
    match = { class = "Gromit-mpx" },
    no_blur = true,
    opacity = "1.0 1.0",
    no_shadow = true,
    size = "100% 100%",
    pin = true,
    float = true,
})

hl.workspace_rule({
    workspace = "special:gromit",
    gaps_in = 0,
    gaps_out = 0,
    -- on_created_empty = "gromit-mpx -a",
})
