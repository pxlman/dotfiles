{
    description = "Nix flake for pxlman";
    inputs = {
        nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.11";
        home-nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.05";
        nixpkgs-unstable.url = "github:NixOs/nixpkgs/nixos-unstable";
        home-manager = {
            url = "github:nix-community/home-manager/release-26.05";
            inputs.nixpkgs.follows = "home-nixpkgs";
        };
        stylix.url = "github:danth/stylix";
        oldnixpkgs.url = "https://github.com/NixOS/nixpkgs/archive/5be55538137a57aa946e56a04c2795668dbdbe21.tar.gz";
        mypkgs.url = "path:./users/pxlman/home/my-pkgs";
        # burpsuitepro.url ="github:xiv3r/Burpsuite-Professional/9689f4ab41bddc9f7bce0f95ecf68e2c2a1e065d";
        pwndbg.url = "github:pwndbg/pwndbg/2b928632dd437c668dea11a93190dd55a9ddd822";
        nixvim.url = "github:nix-community/nixvim";
        hexecute.url = "github:ThatOtherAndrew/Hexecute";
        wizer.url = "github:pxlman/wizer";
        khal.url = "github:pxlman/khal";
        musicless-cli.url = "github:pxlman/musicless-cli";
    };
    outputs = inputs@{self, nixpkgs,nixpkgs-unstable,home-manager, mypkgs, home-nixpkgs, ...}:
        let 
        system = "x86_64-linux";
    pkgs = import nixpkgs {
        inherit system;
        config = {
            android_sdk.accept_license = true;
            allowUnfree = nixpkgs.lib.mkDefault true;
        };
        overlays = pkgsoverlays;
    };
    homepkgs = import home-nixpkgs {
        inherit system;
        config = {
            android_sdk.accept_license = true;
            allowUnfree = nixpkgs.lib.mkDefault true;
        };
        overlays = pkgsoverlays;
    };
    pkgsoverlays = [
        (final: prev: 
            (mypkgs.packages.${system})
        )
        (final: prev: 
            {
                pwndbg = (inputs.pwndbg.packages.${system}.default);
                hexecute = (inputs.hexecute.packages.${system}.default);
                wizer = (inputs.wizer.packages.${system}.default);
                my-khal = (inputs.khal.packages.${system}.default);
                musicless-cli = (inputs.musicless-cli.packages.${system}.default);
            }
        )
    ];
    unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = nixpkgs-unstable.lib.mkDefault true;
    };
    in {
        nixosConfigurations.Ahmed = nixpkgs.lib.nixosSystem {
            inherit system;
            specialArgs = { inherit unstable inputs; };
            modules = [
            {nixpkgs.config.allowUnfree = true;}
                ./system/configuration.nix
                    ./system/hardware-configuration.nix
                    inputs.stylix.nixosModules.stylix
            ];
        };
# Integrate Home Manager
        homeConfigurations = {
            pxlman = home-manager.lib.homeManagerConfiguration {
                pkgs = homepkgs;
                modules = [ 
                    {nixpkgs.config.allowUnfree = true;}
                    ./users/pxlman/home/home.nix 
                    inputs.nixvim.homeModules.nixvim
                ];
                extraSpecialArgs = { 
                    inherit unstable inputs;
                    oldpkgs = import inputs.oldnixpkgs { inherit system;};
                };
            };
        };

    };
}
