-- ========================================
-- FLOATING WINDOW RULES
-- Applications that should float by default
-- ========================================

local vars = require("config.variables")

-- ========================================
-- SYSTEM UTILITIES
-- ========================================
hl.window_rule({
    name = "float-xdg-desktop-portal-gtk",
    match = { class = "^(xdg-desktop-portal-gtk)$" },
    float = true,
})

-- ========================================
-- TERMINAL APPLICATIONS
-- ========================================
hl.window_rule({
    name = "terminal-pseudo",
    match = { class = "^(" .. vars.terminalClass .. ")$" },
    pseudo = true,
})

hl.window_rule({
    name = "float-terminal-monitors",
    match = { class = "^(" .. vars.terminalClass .. ")$", title = "^(top|btm|htop)$" },
    float = true,
})

-- ========================================
-- FILE MANAGERS
-- ========================================
hl.window_rule({
    name = "float-thunar-rename",
    match = { class = "^(thunar|Thunar)$", title = "^(Rename.*)$" },
    float = true,
})

hl.window_rule({
    name = "float-file-roller",
    match = { class = "^(org.gnome.FileRoller)$" },
    float = true,
})

-- ========================================
-- CONFIGURATION TOOLS
-- ========================================
hl.window_rule({
    name = "float-configuration-tools",
    match = {
        class = "^(qt5ct|qt6ct|nwg-look|nwg-displays|org.pulseaudio.pavucontrol|blueman-manager|nm-connection-editor)$",
    },
    float = true,
})

-- ========================================
-- WALLPAPER & THEMING
-- ========================================
hl.window_rule({
    name = "float-waytrogen",
    match = { class = "^(org.Waytrogen.Waytrogen|waytrogen)$" },
    float = true,
})

-- ========================================
-- MEDIA APPLICATIONS
-- ========================================
hl.window_rule({
    name = "float-media-apps",
    match = { class = "^(com.github.unrud.VideoDownloader|com.interversehq.qView)$" },
    float = true,
})
