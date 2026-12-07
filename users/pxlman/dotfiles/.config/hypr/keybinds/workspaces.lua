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
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }))

-- ========================================
-- WORKSPACE SWITCHING (MOST RECENT WITH WINDOWS)
-- ========================================
-- Keeps an MRU list of non-empty workspaces per monitor so SUPER+TAB skips
-- empty workspaces instead of landing on them.

local wsHistory = {}

local function monitorName(mon)
    return mon and mon.name or "default"
end

local function rememberWorkspace(ws)
    if not ws or ws.special or ws.windows == 0 then
        return
    end

    local key = ws.addressable_name
    if not key then
        return
    end

    local mon = monitorName(ws.monitor)
    local history = wsHistory[mon]
    if not history then
        history = {}
        wsHistory[mon] = history
    end

    for i = #history, 1, -1 do
        if history[i] == key then
            table.remove(history, i)
        end
    end

    table.insert(history, 1, key)
end

hl.on("workspace.active", rememberWorkspace)

hl.bind(mainMod .. " + TAB", function()
    local current = hl.get_active_workspace()
    rememberWorkspace(current)

    local monObj = hl.get_active_monitor()
    local mon = monitorName(monObj)
    local history = wsHistory[mon] or {}
    local currentKey = current and current.addressable_name

    for _, key in ipairs(history) do
        if key ~= currentKey then
            local ws = hl.get_workspace(key)
            if ws and not ws.special and ws.windows > 0 and monitorName(ws.monitor) == mon then
                hl.dispatch(hl.dsp.focus({ workspace = key }))
                return
            end
        end
    end

    -- Fallback to Hyprland's own history if ours has nothing usable yet.
    local last = hl.get_last_workspace(monObj)
    if
        last
        and last.addressable_name ~= currentKey
        and not last.special
        and last.windows > 0
        and monitorName(last.monitor) == mon
    then
        hl.dispatch(hl.dsp.focus({ workspace = last.addressable_name }))
    end
end)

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
