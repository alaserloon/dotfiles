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
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
    };

    umbriel = {
      url = "github:noctalia-dev/umbriel/cachix";
    };

    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    sonora = {
      url = "github:sonorahq/sonora";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs@{ self
    , nixpkgs
    , home-manager
    , niri-nix
    , noctalia
    , noctalia-greeter
    , umbriel
    , luciole
    , zen-browser
    , sonora
    , spicetify-nix
    }:
    {
      nixosConfigurations.styx = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/styx/configuration.nix
          umbriel.nixosModules.default
          home-manager.nixosModules.home-manager
          noctalia.nixosModules.default
          {
            home-manager.backupFileExtension = "hm-bak";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.loon = import ./users/loon/default.nix;
            home-manager.sharedModules = [
              niri-nix.homeModules.default
              spicetify-nix.homeManagerModules.default
              luciole.homeModules.default
            ];
          }
        ];
      };

      nixosConfigurations.elysium = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/elysium/configuration.nix
          umbriel.nixosModules.default
          home-manager.nixosModules.home-manager
          noctalia.nixosModules.default
          {
            home-manager.backupFileExtension = "hm-bak";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.lizzy = import ./users/lizzy/default.nix;
            home-manager.sharedModules = [
              niri-nix.homeModules.default
              spicetify-nix.homeManagerModules.default
              luciole.homeModules.default
            ];
          }
        ];
      };

      nixosConfigurations.erebus = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/erebus/configuration.nix
          umbriel.nixosModules.default
          home-manager.nixosModules.home-manager
          noctalia-greeter.nixosModules.default
          {
            home-manager.backupFileExtension = "hm-bak";
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.ellie = import ./users/ellie/home.nix;
            home-manager.sharedModules = [
              niri-nix.homeModules.default
              spicetify-nix.homeManagerModules.default
              luciole.homeModules.default
            ];
          }
        ];
      };

      nixosConfigurations.tartarus = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/tartarus/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.backupFileExtension = "hm-bak";
            home-manager.users.loon = import ./users/tartarus/default.nix;
          }
        ];
      };
    };
}