-- ========================================
-- MEDIA & SYSTEM KEYBINDINGS
-- Audio, brightness, and media controls
-- ========================================

local vars = require("config.variables")

-- ========================================
-- VOLUME CONTROLS (SWAYOSD)
-- ========================================
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"), { locked = true, repeating = true })

-- ========================================
-- HEXECUTE
-- ========================================
hl.bind("SUPER + E", hl.dsp.exec_cmd("hexecute"), { locked = true, repeating = true })
hl.bind("CTRL + SHIFT + ALT + E", hl.dsp.exec_cmd("hexecute"), { locked = true, repeating = true })

-- ========================================
-- BRIGHTNESS CONTROLS
-- ========================================
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness +5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -5"), { locked = true, repeating = true })
hl.bind("XF86Search", hl.dsp.exec_cmd("swayosd-client --brightness +5"), { locked = true, repeating = true })
hl.bind("XF86Explorer", hl.dsp.exec_cmd("swayosd-client --brightness -5"), { locked = true, repeating = true })

-- ========================================
-- MEDIA PLAYBACK CONTROLS
-- ========================================
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(vars.volumeBrightness .. " play_pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(vars.volumeBrightness .. " play_pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(vars.volumeBrightness .. " next_track"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(vars.volumeBrightness .. " prev_track"), { locked = true })

-- ========================================
-- SCREENSHOTS
-- ========================================
-- Fullscreen Screenshot (Save & Copy)
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(
    "grim " .. vars.screenshotDir .. "/screenshot-$(date +'%Y-%m-%d_%H-%M-%S').jpg "
    .. "&& grim - | wl-copy "
    .. "&& notify-send -u normal -a \"Screenshot 󰹑\" \"Screenshot saved at " .. vars.screenshotDir .. "\""))

-- Area Selection Screenshot (Save & Copy)
hl.bind("Print", hl.dsp.exec_cmd(
    "slurp | tee /tmp/selection "
    .. "&& grim -g \"$(cat /tmp/selection)\" - | tee " .. vars.screenshotDir .. "/screenshot-$(date +'%Y-%m-%d_%H-%M-%S').png | wl-copy "
    .. "&& notify-send -u normal -a \"Screenshot\" \"Screenshot copied and saved at " .. vars.screenshotDir .. "\""))

-- ========================================
-- LAPTOP LID SWITCH HANDLING
-- ========================================
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd(
    "hyprctl keyword monitor \"eDP-1, disable\" & hyprctl reload"), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd(
    "hyprctl keyword monitor \"eDP-1, enable\" & hyprctl reload"), { locked = true })
