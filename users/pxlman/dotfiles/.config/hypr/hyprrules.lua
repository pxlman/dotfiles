-- ========================================
-- HYPRLAND WINDOW RULES CONFIGURATION
-- Modular window and layer rules
-- ========================================

-- ========================================
-- RULE MODULES
-- ========================================
require("rules.general")
require("rules.floating")
require("rules.dialogs")
require("rules.media")
require("rules.opacity")
require("rules.layers")

-- ========================================
-- CUSTOM RULES
-- ========================================
-- Add any custom rules here that don't fit into the modules above
-- Example:
-- hl.window_rule({ match = { class = "^(firefox)$" }, workspace = 2 })
-- hl.window_rule({ match = { class = "^(code)$" }, workspace = 3 })
