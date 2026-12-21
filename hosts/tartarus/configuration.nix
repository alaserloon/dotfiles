{ pkgs, ... }:

{
  imports = [
    ./boot.nix
    ./filesystems.nix
    ./packages.nix
    ./services.nix
    ./settings.nix
    ./zfs.nix
  ];

  networking.hostName = "tartarus";
  networking.networkmanager.enable = true;

  # tartarus is the NFS server for /fshore, so its address must stay stable:
  # styx, elysium, and erebus all mount it at 192.168.50.39. Static config
  # matches what the router should lease to enp11s0's MAC (see README).
  networking.nameservers = [ "192.168.50.1" ];

  users.users.loon = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    shell = pkgs.bash;
  };

  system.stateVersion = "25.11";
}