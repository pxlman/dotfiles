{config, lib, pkgs, ... }:
{
    config = {
        programs.freetube = {
            enable = true;
            package = pkgs.freetube;
            settings = {
                allowDashAv1Formats = true;
                checkForUpdates     = false;
                defaultQuality      = "480";
                baseTheme           = "catppuccinMocha";
            };
        };
# Git config
        programs.git = {
            enable = true;
            settings.user = {
                email = config.cfg.github.email;
                name = config.cfg.github.username;
            };
        };
        programs.direnv.enable = true;
        programs.direnv.nix-direnv.enable = true;
        xdg.mimeApps = {
            enable = true;
            defaultApplications = let
                files = package: builtins.attrNames (builtins.readDir "${package}/share/applications");
            getFirstDesktopFile = package:
                let names = builtins.filter (name: builtins.match ".*\\.desktop$" name != null) (files package);
            in if names != [] then builtins.head names else null;
            getEntry = app:
                let name = getFirstDesktopFile app.package;
            in if name != null then name else throw "No .desktop files found in ${app.package}";
            useEntry = app: if app.entry != null then app.entry else getEntry app;
            in {
                "image/png" =           useEntry config.cfg.mimeApps.imageViewer;
                "image/jpeg" =          useEntry config.cfg.mimeApps.imageViewer;
                "video/mp4" =           useEntry config.cfg.mimeApps.videoPlayer;
                "video/mkv" =           useEntry config.cfg.mimeApps.videoPlayer;
                "audio/mp3" =           useEntry config.cfg.mimeApps.videoPlayer;
                "application/pdf" =     useEntry config.cfg.mimeApps.docViewer;
                "application/pptx" =    useEntry config.cfg.mimeApps.docViewer;
                "application/ppt" =     useEntry config.cfg.mimeApps.docViewer;
                "text/plain" =          useEntry config.cfg.mimeApps.textEditor;
                "inode/directory" =     useEntry config.cfg.mimeApps.fileManager;
            };
        };
        home.packages = [
            config.cfg.mimeApps.imageViewer.package
            config.cfg.mimeApps.videoPlayer.package
            config.cfg.mimeApps.docViewer.package
            config.cfg.mimeApps.textEditor.package
            config.cfg.mimeApps.fileManager.package
            config.cfg.mimeApps.browser.package
            config.cfg.terminal.package
        ];
        xdg.desktopEntries = {
            tlauncher = {
                name = "TLauncher";
                genericName = "Minecraft Launcher";
                exec = "env -u WAYLAND_DISPLAY steam-run java -jar /home/pxlman/Downloads/Tlauncher/TLauncher.jar";
                terminal = false;
                categories = [ "Application" "Game" ];
                icon = "minecraft-launcher";
            };
            # neovim = {
            #     name = "neovim";
            #     genericName = "Neovim";
            #     exec = "${config.cfg.terminal.package}/bin/nvim";
            #     terminal = true;
            #     categories = [ "TextEditor" "Utility" ];
            #     icon = "neovim";
            #     mimeType = [ "text/plain" ];
            # };
        };
        programs.neovim = lib.mkIf config.programs.neovim.enable {
            extraPackages = with pkgs; [
                    lua-language-server
                    stylua
                    luajitPackages.luacheck
                    nixd
                    nixfmt-classic
                    clang-tools
                    vscode-extensions.ms-vscode.cpptools
                    vscode-extensions.vadimcn.vscode-lldb
                    jdt-language-server
                    kdePackages.qtdeclarative
                    xclip
                    wl-clipboard
            ];
        };
        programs.tmux = lib.mkIf config.programs.tmux.enable {
            historyLimit = 100000;
            plugins = with pkgs;
            [
                tmuxPlugins.tmux-thumbs
                tmuxPlugins.sensible
                {
                    plugin = tmuxPlugins.catppuccin;
                    extraConfig = '' 
                        set -g @catppuccin_flavor "mocha"
                        set -g @catppuccin_window_status_style "rounded"
                        set -g @catppuccin_status_background "#1e1e2e"
                    '';
                }
                {
                    plugin = tmuxPlugins.vim-tmux-navigator;
                }
                {
                    plugin = tmuxPlugins.continuum;
                    extraConfig = ''
                        set -g @continuum-restore 'on'
                        set -g @continuum-boot 'on'
                        set -g @continuum-save-interval '10'
                    '';
                }
                tmuxPlugins.better-mouse-mode
                tmuxPlugins.yank
            ];
            extraConfig = ''
                set -g default-terminal "tmux-256color"
                set-option -sa terminal-features ',xterm-256color:RGB'

                set-option -g prefix C-i
                unbind-key C-b
                bind-key C-i send-prefix

                set -g mouse on

                unbind %
                unbind '"'
                bind | split-window -h -c "#{pane_current_path}"
                bind - split-window -v -c "#{pane_current_path}"

                set-window-option -g mode-keys vi

                bind-key -T copy-mode-vi v send-keys -X begin-selection
                bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
                bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel

                bind Escape copy-mode

                bind r source-file ~/.config/tmux/tmux.conf

                set-option -g status-position top
                set -g status-right-length 100
                set -g status-left-length 100
                set -g status-left ""
                set -g status-right "#{E:@catppuccin_status_application}"
                set -ag status-right "#{E:@catppuccin_status_session}"
                set -ag status-right "#{E:@catppuccin_status_uptime}"

                unbind p
                bind p paste-buffer
            '';
        };
    };
}
