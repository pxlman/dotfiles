-- ========================================
-- MEDIA WINDOW RULES
-- Picture-in-Picture and media applications
-- ========================================

-- ========================================
-- PICTURE-IN-PICTURE (PIP) RULES
-- ========================================
-- Browser PiP windows
hl.window_rule({
    name = "browser-picture-in-picture",
    match = {
        class = "^(firefox|google-chrome|zen)$",
        title = ".*(Picture-in-Picture|Picture in Picture).*",
    },
    float = true,
    pin = true,
    size = "480 270",
    no_blur = true,
    move = "74.5% 4.25%",
    animation = "slide",
    opaque = true,
})

-- ========================================
-- DEFAULT WORKSPACE ASSIGNMENTS
-- ========================================
hl.window_rule({
    name = "workspace-browsers",
    match = { class = "^(brave-browser|firefox)$" },
    workspace = "2",
})

hl.window_rule({
    name = "workspace-chat",
    match = { class = "^(discord|TelegramDesktop|org.telegram.desktop)$" },
    workspace = "3",
})

hl.window_rule({
    name = "workspace-productivity",
    match = { class = "^(md\\.obsidian\\.Obsidian|Obsidian|obsidian|Gimp|Anki|ONLYOFFICE Desktop Editors|libreoffice)$" },
    workspace = "4",
})

hl.window_rule({
    name = "workspace-development",
    match = { class = "^(VirtualBox Manager|steam|Lutris|Cursor|Code|Heroic|Rare)$" },
    workspace = "9",
})

hl.window_rule({
    name = "workspace-media",
    match = { class = "^(vlc|Emulator|Zathura|org.kde.okular|zoom|qemu)$" },
    workspace = "10",
})
