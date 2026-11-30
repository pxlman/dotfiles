# Hyprland Configuration

A modular Hyprland configuration using the Lua config format introduced in
Hyprland 0.56. Each module is loaded with `require()` relative to
`~/.config/hypr/`, so `require("config.variables")` loads
`config/variables.lua`.

## Structure

### Entry Point

- `hyprland.lua` - Main entry point; loads every core module, keybind module,
  and system-specific module.

### Core Configuration (`config/`)

- `variables.lua` - Global variables and constants
- `environment.lua` - Environment variables
- `borders.lua` - Border styling (wallust compatible)
- `autostart.lua` - Startup applications
- `appearance.lua` - Visual styling and effects
- `animations.lua` - Animation settings
- `layouts.lua` - Window layout configurations
- `input.lua` - Keyboard, mouse, touchpad, and gesture settings
- `plugins.lua` - Third-party plugin configurations (currently commented out)
- `variables.conf` - Variables used by `hypridle` and `hyprlock`, which still
  use the hyprlang format
- `hyprswitch.css` - Generated stylesheet for the window switcher

### Keybindings (`keybinds/`)

- `applications.lua` - Application launchers and utilities
- `windows.lua` - Window management
- `workspaces.lua` - Workspace navigation and management
- `media.lua` - Media controls, screenshots, and system bindings

### Window Rules (`rules/`)

- `general.lua` - Basic window behavior and system fixes
- `floating.lua` - Applications that should float by default
- `dialogs.lua` - Modal dialogs and file choosers
- `media.lua` - Picture-in-Picture and media applications
- `opacity.lua` - Transparency settings for applications
- `layers.lua` - Layer-specific visual effects and behavior

### System-Specific

- `monitors.lua` - Display configuration
- `hyprrules.lua` - Main window rules module (loads all rule modules)
- `hypridle.conf` - Idle management (hyprlang)
- `hyprlock.conf` - Screen lock configuration (hyprlang)

## Customization

Edit `config/variables.lua` to customize:

- Applications and paths
- Theme colors and fonts
- Layout settings
- Animation timing
- Opacity values

After editing, validate the configuration with:

```sh
hyprland --verify-config -c ~/.config/hypr/hyprland.lua
```

Reload a running session with `hyprctl reload`.
