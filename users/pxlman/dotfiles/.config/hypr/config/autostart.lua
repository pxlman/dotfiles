-- ========================================
-- AUTOSTART APPLICATIONS
-- Applications launched at Hyprland startup
-- ========================================

local vars = require("config.variables")

hl.on("hyprland.start", function()
    -- ========================================
    -- CORE SYSTEM SERVICES
    -- ========================================
    hl.exec_cmd("hypridle")
    -- hl.exec_cmd("hyprpolkitagent")
    hl.exec_cmd("udiskie")
    -- hl.exec_cmd("avizo-service")
    -- hl.exec_cmd("swayosd-server")
    hl.exec_cmd("wizer ~/.config/wizer/config.json")

    -- ========================================
    -- WORKSPACE MANAGEMENT
    -- ========================================
    hl.exec_cmd("hyprswitch init --show-title --size-factor 5 --workspaces-per-row 4 --custom-css "
        .. vars.configDir .. "/config/hyprswitch.css")

    -- ========================================
    -- ADDITIONAL SERVICES
    -- ========================================
    -- hl.exec_cmd("blueman-applet")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("nm-applet")
    -- hl.exec_cmd("gammastep -O 4000K")
    --
    -- ========================================
    -- WALLPAPER & THEMING
    -- ========================================
    hl.exec_cmd("waybar")
    hl.exec_cmd("bongocat --config ~/.config/bongocat.conf --watch-config")
    hl.exec_cmd("waytrogen --restore")
end)
