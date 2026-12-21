{ pkgs, ... }:

{
  imports = [
    ./boot.nix
    ./desktop.nix
    ./filesystems.nix
    ./packages.nix
    ./services.nix
    ./settings.nix
    ../../programs/steam.nix
    ../../programs/sunshine.nix
    ../../programs/thunar/nixos.nix
  ];

  networking.hostName = "erebus";
  networking.networkmanager.enable = true;

  users.users.ellie = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "bluetooth" ];
    shell = pkgs.bash;
  };

  users.users.loon = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.bash;
  };

  system.stateVersion = "25.11";
}