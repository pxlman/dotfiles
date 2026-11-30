-- ========================================
-- HYPRLAND MAIN CONFIGURATION (Lua)
-- Modular configuration entry point
--
-- Hyprland 0.56+ uses Lua for its configuration.
-- Modules are resolved relative to this file, so
-- require("config.variables") loads ./config/variables.lua
-- ========================================

-- ========================================
-- CORE CONFIGURATION MODULES
-- ========================================
require("config.environment")
require("config.borders")
require("config.autostart")
require("config.appearance")
require("config.animations")
require("config.layouts")
require("config.input")
require("config.plugins")

-- ========================================
-- KEYBINDING MODULES
-- ========================================
require("keybinds.applications")
require("keybinds.windows")
require("keybinds.workspaces")
require("keybinds.media")

-- ========================================
-- SYSTEM-SPECIFIC MODULES
-- ========================================
require("monitors")
require("hyprrules")
