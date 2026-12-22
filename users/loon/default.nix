{ ... }:

{
  imports = [
    ./packages.nix
    ./programs.nix
    ./flatpak.nix
    ./xdg.nix
    ./session.nix
    ./desktop/niri
    ./desktop/umbriel
    ./shell/kitty.nix
    ./shell/bash.nix
    ./shell/fish
    ./shell/helix
    ./shell/zellij
    ./programs/noctalia
    ../../programs/luciole/luciole.nix
    ../../programs/thunar/home.nix
    ../../programs/obs.nix
    ../../programs/sonora.nix
    ../../programs/spicetify.nix
  ];

  home.username = "loon";
  home.homeDirectory = "/home/loon";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
  nixpkgs.config.allowUnfree = true;

  home.file.".bin" = {
    source = ../../hosts/tartarus/bin;
    recursive = true;
  };
}
