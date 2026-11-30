-- ========================================
-- GLOBAL VARIABLES & CONSTANTS
-- Centralized variable definitions
--
-- NOTE: config/variables.conf is kept for hypridle/hyprlock,
-- which still use the hyprlang format.
-- ========================================

local vars = {}

-- ========================================
-- APPLICATION VARIABLES
-- ========================================
vars.mainMod = "SUPER"
vars.terminal = "alacritty"
vars.terminalClass = "Alacritty"
vars.fileManager = "nemo"
vars.browser = "brave --password-store=basic"
vars.launcher = "wofi --show drun"
vars.volumeBrightness = "~/.config/scripts/media/volume-brightness.sh"

-- ========================================
-- DIRECTORY PATHS
-- ========================================
vars.configDir = "~/.config/hypr"
vars.scriptsDir = "~/.config/scripts"
vars.wallpaperDir = "~/Pictures/Wallpapers"
vars.screenshotDir = "~/Pictures/Screenshots"

-- ========================================
-- THEME VARIABLES
-- ========================================
vars.cursorTheme = "Bibata-Modern-Classic"
vars.cursorSize = 21
vars.fontFamily = "Caskaydia Cove Nerd Font"
vars.fontMono = "UbuntuMono Nerd Font"

-- ========================================
-- LAYOUT CONSTANTS
-- ========================================
vars.gapsIn = 3
vars.gapsOut = 13
vars.borderSize = 5
vars.rounding = 5
vars.masterRatio = 0.5

-- ========================================
-- ANIMATION TIMING
-- ========================================
vars.animSpeed = 2
vars.animSpeedFast = 1
vars.animSpeedSlow = 5

-- ========================================
-- OPACITY VALUES
-- ========================================
vars.opacityActive = 1.0
vars.opacityInactive = 0.95
vars.opacityFloat = 0.95
vars.opacitySpecial = 0.8

-- ========================================
-- TIMEOUT VALUES (in seconds)
-- ========================================
vars.timeoutDim = 300      -- 5 minutes
vars.timeoutLock = 600     -- 10 minutes
vars.timeoutScreen = 900   -- 15 minutes
vars.timeoutSuspend = 1200 -- 20 minutes

return vars
