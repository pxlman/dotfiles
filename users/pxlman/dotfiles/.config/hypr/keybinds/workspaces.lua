-- ========================================
-- WORKSPACE KEYBINDINGS
-- Navigate and manage workspaces
-- ========================================

local vars = require("config.variables")
local mainMod = vars.mainMod

-- ========================================
-- WORKSPACE NAVIGATION & WINDOW MOVEMENT (1-10)
-- ========================================
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- ========================================
-- SPECIAL WORKSPACE (SCRATCHPAD)
-- ========================================
hl.bind(mainMod .. " + I", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.window.move({ workspace = "special:magic" }))

-- ========================================
-- WORKSPACE OVERVIEW (COMMENTED)
-- ========================================
-- hl.bind(mainMod .. " + X", hl.plugin.hyprexpo:toggle())

-- ========================================
-- WORKSPACE SCROLLING
-- ========================================
hl.bind(mainMod .. " + comma", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + period", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "previous_per_monitor" }))

-- ========================================
-- WINDOW SWITCHING (ALT-TAB STYLE)
-- ========================================
hl.bind("SUPER + grave", hl.dsp.exec_cmd(
    "hyprswitch gui --mod-key super --key grave --close mod-key-release "
    .. "--reverse-key=key=tab --sort-recent --max-switch-offset 0 && hyprswitch dispatch"))

-- ========================================
-- ALTERNATIVE WINDOW CYCLING (COMMENTED)
-- ========================================
-- hl.bind(mainMod .. " + TAB", hl.dsp.window.cycle_next())
-- hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.window.cycle_next({ next = false }))
