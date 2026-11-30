-- ========================================
-- DIALOG WINDOW RULES
-- Modal dialogs and file choosers
-- ========================================

-- ========================================
-- COMMON FILE DIALOGS
-- ========================================
hl.window_rule({
    name = "float-common-file-dialogs",
    match = {
        title = "^(Open File|Select a File|Choose wallpaper|Open Folder|Save As|Library|File Upload)(.*)$",
    },
    float = true,
})

-- ========================================
-- FILE OPERATION DIALOGS
-- ========================================
hl.window_rule({
    name = "float-file-operation-dialogs",
    match = { title = "^(File Operation Progress|Confirm to replace files)$" },
    float = true,
})

-- ========================================
-- BROWSER DIALOGS
-- ========================================
-- Authentication dialogs
hl.window_rule({
    name = "float-browser-auth-dialogs",
    match = { class = "^brave-browser$", title = ".*accounts.*" },
    float = true,
})

-- File dialogs with specific sizes
hl.window_rule({
    name = "size-browser-file-dialogs",
    match = {
        class = "^(firefox|google-chrome|zen)$",
        title = "^(Save As|Choose Files|Open File)$",
    },
    size = "800 600",
})

-- ========================================
-- APPLICATION-SPECIFIC DIALOGS
-- ========================================
-- qView image viewer
hl.window_rule({
    name = "qview-window",
    match = { class = "^(com.interversehq.qView)$" },
    size = "800 450",
    fullscreen_state = "1 3",
    content = "photo",
    no_blur = true,
})
