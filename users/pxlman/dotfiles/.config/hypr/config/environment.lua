-- ========================================
-- ENVIRONMENT VARIABLES
-- System and application environment setup
-- ========================================

-- ========================================
-- CURSOR CONFIGURATION (commented)
-- ========================================
-- hl.env("XCURSOR_SIZE", "21")
-- hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
-- hl.env("HYPRCURSOR_SIZE", "21")
-- hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")

-- ========================================
-- WAYLAND APPLICATION SUPPORT
-- ========================================
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- ========================================
-- XDG DESKTOP PORTAL
-- ========================================
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- ========================================
-- QT CONFIGURATION
-- ========================================
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")

-- ========================================
-- GTK CONFIGURATION
-- ========================================
hl.env("GDK_BACKEND", "wayland,x11")

-- ========================================
-- ADDITIONAL WAYLAND VARIABLES (commented)
-- ========================================
-- hl.env("SDL_VIDEODRIVER", "wayland")
-- hl.env("CLUTTER_BACKEND", "wayland")

-- ========================================
-- DPI SCALING
-- ========================================
hl.env("QT_SCALE_FACTOR", "1.2")
-- hl.env("QT_FONT_DPI", "1.5")
hl.env("GDK_DPI_SCALE", "1.2") -- This scales up gtk xwayland apps
hl.env("GDK_SCALE", "1.2")     -- This scales up gtk native wayland apps
-- hl.env("XsettingsDPI", "200")
