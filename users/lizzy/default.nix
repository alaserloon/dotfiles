{ ... }:

{
  imports = [
    ./packages.nix
    ./programs.nix
    ./flatpak.nix
    ./xdg.nix
    ./session.nix
    ../../desktop/niri/niri.nix
    ../../desktop/umbriel
    ../../shell/kitty.nix
    ../../shell/bash.nix
    ../../shell/fish
    ../../shell/helix
    ../../shell/zellij
    ../../programs/noctalia
    ../../programs/thunar/home.nix
    ../../programs/obs.nix
    ../../programs/sonora.nix
    ../../programs/spicetify.nix
  ];

  home.username = "lizzy";
  home.homeDirectory = "/home/lizzy";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
  nixpkgs.config.allowUnfree = true;
}
