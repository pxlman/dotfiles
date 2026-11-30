{lib, config, pkgs, ... }:
{
    imports = [
        ./attrs.nix
        ./wm.nix
        ./services.nix
        ./programs.nix
        ./shell.nix
        # ./packages.nix
        ./gaming.nix
        ./hacking.nix
        ./development.nix
    ];
}
