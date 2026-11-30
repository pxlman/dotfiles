-- ========================================
-- APPLICATION KEYBINDINGS
-- Launch and manage applications
-- ========================================

local vars = require("config.variables")
local mainMod = vars.mainMod

-- ========================================
-- PRIMARY APPLICATIONS
-- ========================================
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(vars.terminal))
hl.bind(mainMod .. " + F1", hl.dsp.exec_cmd(vars.fileManager))
hl.bind(mainMod .. " + F2", hl.dsp.exec_cmd(vars.browser))
hl.bind(mainMod .. " + F3", hl.dsp.exec_cmd("discord"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("~/.config/rofi/launchers/type-1/drun.sh || " .. vars.launcher))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("~/.config/rofi/launchers/type-1/run.sh || " .. vars.launcher))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("~/.config/rofi/powermenu/type-1/powermenu.sh || " .. vars.launcher))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("~/.config/rofi/clipboard.sh | rofi -dmenu -theme ~/.config/rofi/launchers/type-1/style-9.rasi | cliphist decode | wl-copy"))

-- ========================================
-- SYSTEM UTILITIES
-- ========================================
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("pgrep wlogout || wlogout -b 2"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a"))

-- ========================================
-- WALLPAPER & THEMING
-- ========================================
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("waytrogen"))

-- ========================================
-- WAYBAR MANAGEMENT
-- ========================================
hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd("pkill waybar && hyprctl dispatch exec waybar"))
hl.bind(mainMod .. " + ALT + W", hl.dsp.exec_cmd("pgrep -x waybar >/dev/null && killall waybar || waybar &"))

-- ========================================
-- ADDITIONAL UTILITIES
-- ========================================
hl.bind(mainMod .. " + ALT + B", hl.dsp.exec_cmd("bongocat -c ~/.config/bongocat/bongo.conf --toggle"))

-- ========================================
-- NOTIFICATIONS (COMMENTED)
-- ========================================
-- hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("swaync-client -t"))
