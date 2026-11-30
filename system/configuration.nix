# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
{ config, lib, pkgs,unstable, ... }:
{
	imports = [ 
           ./modules/default.nix
        ];

	environment.variables = {
		# PYTHONPATH = "${pkgs.python312}/lib/python3.12/site-packages";
	};
	environment.shellAliases = {
		man = "batman";
	};
	users.extraGroups.vboxusers.members = [ config.cfg.username ];
# Define a user account. Don't forget to set a password with ‘passwd’.
	# nixpkgs.config.allowUnfree = true;
 #        nixpkgs.config.android_sdk.accept_license = true;

	users.users."${config.cfg.username}" = {
		shell = pkgs.zsh;
		isNormalUser = true;
		initialPassword = "1234";
		extraGroups = config.cfg.userExtraGroups;
		packages = lib.concatLists (builtins.attrValues config.cfg.userPackages);
	};
        services.wyoming.faster-whisper.servers.main = {
          enable = true;
          model = "small-int8";
          language = "en";
          device = "cpu";
          uri = "tcp://127.0.0.1:10300";
        };
        services.ollama = {
          enable = true;
          package = pkgs.ollama-vulkan;
        };
# Stylix For autostyling
	stylix = {
		enable = false;
		# image = "/etc/nixos/files/lightdm-wallpaper";
		base16Scheme = "${pkgs.base16-schemes}/share/themes/rose-pine.yaml";
		# cursor = {
		# 	name = "Bibata-Modern-Classic";
		# 	package = pkgs.bibata-cursors;
		# 	size = 10;
		# };
		# polarity = "dark";
		# targets = {
		# 	gtk.enable = false; # This will make it only with others like: grub, lightdm, nixos-icons
		# 	gnome.enable = false;
		# 	nixos-icons.enable = false;
		# };
	};

	qt = { 
		enable = false;
		# platformTheme = "gtk3";
		# style = "gtk3";
	};

# List packages installed in system profile. To search, run:
# $ nix search wget
	environment.systemPackages = config.cfg.systemPackages;

# Copy the NixOS configuration file and link it from the resulting system
# (/run/current-system/configuration.nix). This is useful in case you
# accidentally delete configuration.nix.
# system.copySystemConfiguration = true;

# This option defines the first version of NixOS you have installed on this particular machine,
# and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
#
# Most users should NEVER change this value after the initial install, for any reason,
# even if you've upgraded your system to a new NixOS release.
#
# This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
# so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
# to actually do that.
#
# This value being lower than the current NixOS release does NOT mean your system is
# out of date, out of support, or vulnerable.
#
# Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
# and migrated your data accordingly.
#
	nix.settings.experimental-features = ["nix-command" "flakes"];
	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 2d";
	};
# For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
	system.stateVersion = "26.11"; # Did you read the comment?

#	home-manager.users.pxlman = import ./home.nix;
}


