-- ========================================
-- WINDOW MANAGEMENT KEYBINDINGS
-- Control window behavior and layout
-- ========================================

local vars = require("config.variables")
local mainMod = vars.mainMod

-- ========================================
-- BASIC WINDOW ACTIONS
-- ========================================
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.kill())
hl.bind(mainMod .. " + S", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + M", function()
    local ws = hl.get_active_workspace()
    if not ws then
        return
    end

    local base = hl.get_config("general.layout")
    hl.workspace_rule({
        workspace = ws.addressable_name,
        layout = ws.tiled_layout == "monocle" and base or "monocle",
    })
end)
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

hl.bind(mainMod .. " + SHIFT + mouse_down", function()
    hl.config({ cursor = { zoom_factor = 1.7 } })
end)
hl.bind(mainMod .. " + SHIFT + mouse_up", function()
    hl.config({ cursor = { zoom_factor = 1 } })
end)

-- ========================================
-- LAYOUT MANAGEMENT
-- ========================================
hl.bind(mainMod .. " + O", hl.dsp.layout("swapwithmaster"))
hl.bind(mainMod .. " + N", hl.dsp.window.bring_to_top())

-- ========================================
-- WINDOW FOCUS (VIM-STYLE)
-- ========================================
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))
local function cycleWindows(next)
    local ws = hl.get_active_workspace()
    local opts = { next = next }
    if ws and ws.tiled_layout == "monocle" then
        opts.tiled = true
    end
    hl.dispatch(hl.dsp.window.cycle_next(opts))
end

hl.bind("ALT + TAB", function() cycleWindows(true) end)
hl.bind("ALT + SHIFT + TAB", function() cycleWindows(false) end)

-- ========================================
-- WINDOW MOVEMENT (VIM-STYLE)
-- ========================================
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.move({ direction = "down" }))

-- ========================================
-- MOUSE BINDINGS
-- ========================================
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
