{config, lib, pkgs, ...}:
{
    imports = [
        ../attrs.nix
        ./boot.nix
        ./programs.nix
        ./services.nix
        ./misc.nix
        ./hardware.nix
        ./networking.nix
    ];
}
