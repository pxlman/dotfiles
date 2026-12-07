{ config, lib, pkgs, unstable, oldpkgs, inputs, ... }:

{
    imports = [
      ../../modules/default.nix
    ];
    gaming.enable = true;
home.stateVersion = "26.11";
home.username = config.cfg.username;
home.homeDirectory = config.cfg.homeDirectory;
home.packages = lib.concatLists (builtins.attrValues config.cfg.userPackages);
home.enableNixpkgsReleaseCheck = true;

home.file = {
    ".config" = {
        enable = true;
        source = ../dotfiles/.config;
        recursive = true;
        force = true;
    };
    ".config/home-manager" = {
        enable = true;
        source = ../home;
        recursive = true;
        force = true;
    };
    ".conky" = {
        enable = true;
        source = ../dotfiles/.conky;
        recursive = true;
    };
    ".xinitrc" = {
        enable = true;
        source = ../dotfiles/.xinitrc;
    };
};
home.sessionPath = config.cfg.sessionPath;
home.sessionVariables = config.cfg.sessionVariables;
xdg.userDirs = {
  enable = true;
  createDirectories = true;
};
}
