{ ... }:

{
  imports = [
    ../loon/shell/bash.nix
    ../loon/shell/fish
    ../loon/shell/helix
    ../loon/shell/zellij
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