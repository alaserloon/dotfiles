{
  description = "NixOS configuration with Niri and Noctalia";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri-nix = {
      url = "git+https://codeberg.org/BANanaD3V/niri-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-proton-cachyos = {
      url = "github:kimjongbing/nix-proton-cachyos";
    };

  };

  outputs =
    inputs@{ self
    , nixpkgs
    , home-manager
    , niri-nix
    , noctalia
    , spicetify-nix
    , nix-proton-cachyos
    }:
    {
      nixosConfigurations.elysium = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/elysium/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.backupFileExtension = "bak";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.lizzy = import ./users/lizzy/home.nix;
            home-manager.sharedModules = [
              niri-nix.homeModules.default
              noctalia.homeModules.default
              spicetify-nix.homeManagerModules.default
            ];
          }
        ];
      };
    };
}
