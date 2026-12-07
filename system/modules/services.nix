{config, lib, pkgs, unstable, ...}:

{
  # Enable the GNOME keyring service for hyprland
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.hyprland.enableGnomeKeyring = lib.mkIf ( lib.and config.services.gnome.gnome-keyring.enable (config.programs.hyprland.enable) ) true;

    services.nfs.server.enable = true;
    services.nfs.server.exports = ''
    ${config.cfg.home}/Documents/adv-OS/tinysystem/nfsroot 192.168.0.100(rw,no_root_squash,no_subtree_check)
    /home/shared *(rw,no_root_squash,no_subtree_check)
    /mnt/ubuntu *(ro,sync,no_subtree_check)
  '';

	services.udisks2 = {
          enable = true;
          settings = {
            "mount_options.conf" = {
              defaults = {
                "ntfs:ntfs3_defaults"="uid=$UID,gid=$GID";
                "ntfs:ntfs3_allow"="uid=$UID,gid=$GID,umask,dmask,fmask,iocharset,discard,nodiscard,sparse,nosparse,hidden,nohidden,sys_immutable,nosys_immutable,showmeta,noshowmeta,prealloc,noprealloc,hide_dot_files,nohide_dot_files,windows_names,nocase,case";
                "ntfs:ntfs_defaults" = "uid=$UID,gid=$GID,windows_names";
                "ntfs:ntfs_allow" = "uid=$UID,gid=$GID,umask,dmask,fmask,locale,norecover,ignore_case,windows_names,compression,nocompression,big_writes";
              };
            };
          };
        };
# Openning dbus
		services.dbus.enable = true;
# Enable the X11 windowing system.
	services.xserver.enable = true;
        services.xserver.autorun  = false; # new to me
	services.xserver.videoDrivers = [ "amdgpu" ];
	services.xserver.windowManager.bspwm.enable = true;

# Configure keymap in X11
	services.xserver.xkb = {
		layout = config.cfg.xkb.layout;
		variant = "";
		options = config.cfg.xkb.options;
	};
# Changing the dpi to make things bigger
	# services.xserver.dpi = 130; # Default is null
# Enable the GDM display manager
	services.xserver.displayManager.startx.enable = true; # Adding xinitrc to the
	services.xserver.displayManager.lightdm.enable = false;
	services.xserver.displayManager.lightdm.background = lib.mkForce ./files/lightdm-wallpaper;
        services.avahi = {
          nssmdns4 = true;
          enable = true;
          settings.publish = {
            disable-publishing = false;
            publish-domain = true;
            disable-user-service-publishing = false;
            publish-addresses = true;
          };
        };
	services.displayManager.ly = {
		enable = true;
		settings = {
			# animation = "doom";
			# bigclock = "en";
			# clock = "%c";
			xinitrc = "~/.xinitrc";
			asterisk = "+";
		};
	};

# Add xinitrc to the sessions /usr/share/sessions
	services.xserver.displayManager.session = [
	{
		name = "xinitrc";
		manage = "desktop";
		start = "$HOME/.xinitrc";
	}
	];
# Repeating rate characters in the Terminal
# equivelant to: xset r rate 400 40
	services.xserver.autoRepeatDelay = 400;
	services.xserver.autoRepeatInterval = 30;

# Xrandr
	services.xserver.xrandrHeads = [
		"eDP-1"
			"HDMI-0"
			"HDMI-1"
	];
        virtualisation.waydroid.enable = true;
        environment.systemPackages = [ pkgs.waydroid-helper ];
        systemd = {
            packages = [ pkgs.waydroid-helper pkgs.usb-modeswitch ];
            services.waydroid-mount.wantedBy = [ "multi-user.target" ];
        };


        # SwayOSD
        # services.udev.packages = [ pkgs.swayosd ];
        services.udev = {
            enable = true;
            packages = [ pkgs.usb-modeswitch pkgs.usb-modeswitch-data ];
        };
        environment.etc."usb_modeswitch.d".source = "${pkgs.usb-modeswitch-data}/share/usb_modeswitch";
        # services.usb-modeswitch.enable = true;
        # services.dbus.packages = [ pkgs.swayosd ];
        systemd.services.swayosd-libinput-backend = {
            description = "SwayOSD LibInput backend for listening to certain keys like CapsLock, ScrollLock, VolumeUp, etc.";
            documentation = [ "https://github.com/ErikReider/SwayOSD" ];
            wantedBy = [ "graphical.target" ];
            partOf = [ "graphical.target" ];
            after = [ "graphical.target" ];

            serviceConfig = {
                Type = "dbus";
                BusName = "org.erikreider.swayosd";
                ExecStart = "${pkgs.swayosd}/bin/swayosd-libinput-backend";
                Restart = "on-failure";
            };
        };


# Enable touchpad support (enabled default in most desktopManager).
	services.libinput.enable = true;
	services.libinput.touchpad.naturalScrolling = true;
# Enable CUPS to print documents.
	services.printing.enable = true;
	services.printing.drivers = with pkgs;[
# samsung-unified-linux-driver
		samsung-unified-linux-driver_1_00_37
# samsung-unified-linux-driver_1_00_36
# splix
	];
	services.logind.settings.Login = {
		# lidSwitch = "suspend";
                HandleLidSwitch = "suspend";
		# lidSwitchExternalPower = "suspend";
                HandleLidSwitchExternalPower = "suspend";
	};

# Enable ssh service
#services.sshd.enable = true;
## Enable sound.
	services.pulseaudio.enable = false; # Enables Audio Throught pulseaudio package
## Or use
	services.pipewire = {
		enable = true;
		alsa.enable = true;
		pulse.enable = true;  # provides a PulseAudio server replacement
		wireplumber.enable = true;
	};
	services.blueman.enable = true;
# services.udev = {
# 	enable = false;
# 	extraRules = ''
# 		KERNEL=="js[0-9]", ENV{ID_BUS}=="bluetooth", 
# 		SUBSYSTEM=="input", MODE="0664", TAG+="uaccess",
# 		SYMLINK+="input/by-id/$env{ID_BUS}-controller-%n-joystick" KERNEL=="event[0-9]*",
# 		ENV{ID_BUS}=="bluetooth", SUBSYSTEM=="input", MODE="0664",
# 		TAG+="uaccess", SYMLINK+="input/by-id/$env{ID_BUS}-controller-%n-event-joystick"

# 		'';
# };
	services.xserver.desktopManager.retroarch.enable = true;
	services.xserver.desktopManager.retroarch.package = (
        pkgs.retroarch.withCores (cores: with cores; [
              genesis-plus-gx # Sega MS/GG/MD/CD
              snes9x # snes
              snes9x2010 # snes improved
              ppsspp # psp
              pcsx2 # PS 2
              pcsx-rearmed # PS
              play # PS 2
              sameboy # gameboy
              blastem # sega
              swanstation # PS
              beetle-saturn # Sega saturn
              beetle-wswan #
              beetle-psx-hw # PS
              dosbox-pure # DOSBOX with auto mapping
              dolphin # wii
        ]));
# Enable the OpenSSH daemon.
	services.openssh.enable = true;

# Syncthing
	services.syncthing ={
		enable = false; # just use this till it work with me
#systemctl --user enable --now syncthing.service
			user = config.cfg.username;
#	settings = {
#		folders = {
#			"/home/pxlman/Sync/Notes" = {
#				enable = true;
#				id = "obsidian-notes";
#				name = "Notes";
#				devices = [ "phone" ];
#			};
#		};
#		devices = {
#			"phone" = {
#				id = "YAGJ4X5-IEBXLL2-O6H6JJU-4Q7U26T-PZVQY6T-YDHJ43B-KSO45I2-MCZWBQO";
#				name = "phone";
#				autoAcceptFolders = true;
#			};
#		};
#	};
#overrideFolders = false;
#overrideDevices = false;
#guiAddress = "127.0.0.1:9191";
	};
# Open ports in the firewall.
# Or disable the firewall altogether.
	services.vsftpd = {
		enable = true;
		localUsers = true;
		writeEnable = true;
		userlist = [ config.cfg.username "12345" ];
		userlistEnable = true;
# userDbPath = /etc/vsftpd/userDB;
	};
	services.tlp = {
		enable = true;
                package = pkgs.tlp;
		settings = {
			#TLP_DEFAULT_MODE = "BAT";
			CPU_SCALING_GOVERNOR_ON_AC = "performance";
			CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

			CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
			CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

                        # CPU_HWP_DYN_BOOST_ON_AC=1; # Enable hardware controlled boost
                        # CPU_HWP_DYN_BOOST_ON_BAT=1; # Enable hardware controlled boost
                        #
                        # RADEON_DPM_PERF_LEVEL_ON_AC="auto";
                        # RADEON_DPM_PERF_LEVEL_ON_BAT="auto"; # high - low - auto
                        #
                        # RADEON_DPM_STATE_ON_AC="performance";
                        # RADEON_DPM_STATE_ON_BAT="battery";
                        #
                        # AMDGPU_ABM_LEVEL_ON_AC=0; # 0=off, 1=low, 2=medium, 3=high
                        # AMDGPU_ABM_LEVEL_ON_BAT=2; # 0=off, 1=low, 2=medium, 3=high
                        #
                        # PLATFORM_PROFILE_ON_AC="performance"; # balanced - power-saver - performance
                        #
			CPU_BOOST_ON_AC=1;
			CPU_BOOST_ON_BAT=0;

			CPU_MIN_PERF_ON_AC = 0;
			CPU_MAX_PERF_ON_AC = 100;
			CPU_MIN_PERF_ON_BAT = 0;
			CPU_MAX_PERF_ON_BAT = 70;

#Optional helps save long term battery health
			START_CHARGE_THRESH_BAT0 = 60; # 40 and bellow it starts to charge
			STOP_CHARGE_THRESH_BAT0 = 81; # 80 and above it stops charging
		};
	};
}
