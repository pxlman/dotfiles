{ config, lib, pkgs, unstable, ... }:

with lib;

let
  username = "pxlman";
in {
  options.cfg = {
    username = mkOption {
      type = types.str;
      default = username;
      description = "Home-manager primary user name";
    };
    homeDirectory = mkOption {
      type = types.str;
      default = "/home/${username}";
      description = "Home directory path";
    };

    github = {
      username = mkOption {
        type = types.str;
        default = "pxlman";
        description = "GitHub username";
      };
      email = mkOption {
        type = types.str;
        default = "agxgv7573@gmail.com";
        description = "GitHub email";
      };
    };

    terminal = {
      package = mkOption {
        type = types.package;
        default = pkgs.alacritty;
        description = "Default terminal package";
      };
      name = mkOption {
        type = types.str;
        default = "alacritty";
        description = "Default terminal name";
      };
    };

    mimeApps = mkOption {
      type = types.attrsOf (types.submodule {
        options = {
          package = mkOption {
            type = types.package;
            description = "Package providing the desktop entry";
          };
          entry = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = "Desktop entry file name override";
          };
        };
      });
      default = {
        imageViewer.package = pkgs.eog;
        videoPlayer.package = pkgs.vlc;
        docViewer.package = pkgs.kdePackages.okular;
        docViewer.entry = "org.kde.okular.desktop";
        textEditor.package = pkgs.gedit;
        fileManager.package = pkgs.nemo-with-extensions;
        browser.package = pkgs.brave;
      };
      description = "Default MIME application mappings";
    };

    sessionVariables = mkOption {
      type = types.attrsOf types.str;
      default = {
        LIBVA_DRIVER_NAME = "x86_64 VDPAU_DRIVER=va_gl";
        VK_DRIVER_FILES = "/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json:/run/opengl-driver-32/share/vulkan/icd.d/radeon_icd.i686.json";
        GTK_THEME = "Materia-dark";
        NIXPKGS_ALLOW_UNFREE = "1";
        EDITOR = "nvim";
        VISUAL = "nvim";
      };
      description = "Home session environment variables";
    };

    sessionPath = mkOption {
      type = types.listOf types.str;
      default = [
        "$HOME/.local/bin"
        "$HOME/.myapps"
        "/bin"
        "$HOME/dotfiles"
        "$HOME/.npm-global/bin"
        "$ANDOID_HOME/emulator"
        "$ANDROID_HOME/platform-tools"
      ];
      description = "Home session PATH entries";
    };

    userPackages = mkOption {
      type = types.attrsOf (types.listOf types.package);
      default = {
        system = with pkgs; [
          dconf pkg-config nix-index capstone
          qemu_full linux-wifi-hotspot pstree squashfsTools
          libdecor wayland wayscriber wayland-protocols mesa-demos
          distrobox gromit-mpx arduino-ide mission-center
          libnotify evtest htop dpkg
          xorg.xf86videovboxvideo xkill wmctrl
          SDL2 localstack
          nixos-generators
        ];
        wm = with pkgs; [
          swayosd libinput rofi wofi
          hypridle wl-clipboard hyprpolkitagent
          swww waybar hyprpicker wlogout waytrogen wallust
          conky nitrogen grim slurp
          nwg-displays nwg-look lxappearance font-manager
          rofi-power-menu rofi-emoji
          avizo bongocat nsalah graphite-gtk-theme
        ];
        services = with pkgs; [
          activitywatch aw-watcher-window-wayland
          xclip xdotool udiskie mimeo bat lf
          dunst pavucontrol brightnessctl redshift
          miniserve syncthing appimage-run
          playerctl gvfs ollama
          pulseaudio pamixer
          unstable.yt-dlp
        ];
        media = with pkgs; [
          krita flameshot mpv audacity gimp
          shotcut avidemux handbrake kdePackages.kdenlive
          vlc loupe eog simplescreenrecorder peaclock
        ];
        applications = with pkgs; [
          nemo-with-extensions xfce.thunar
          telegram-desktop hexchat firefox
          zathura kdePackages.okular pdfmixtool qbittorrent
          unstable.discord openboard zeal
          emacs emacsPackages.doom
          anki-bin unstable.obsidian cherrytree gparted
          libreoffice xournalpp weylus
          logseq p3x-onenote stirling-pdf kiwix
          gnome-clocks quran plantuml
          wayscriber
          pkgs.zoom-us
          antigravity
          ruffle
        ];
        cli = with pkgs; [
          helix nettools eza ascii kalker my-khal
        ];
        dev = with pkgs; [
          cargo rustc jq
          hexecute wizer
          opencode
          xfox
          openapi-tui
          openapi-generator-cli
          pkgs.nest-cli
          git-cliff
        ];
      };
      description = "User package sets organized by category";
    };
  };
  config = {
    programs.neovim.enable = true;
  };
}
