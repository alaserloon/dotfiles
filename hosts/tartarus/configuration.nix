{ pkgs, ... }:

{
  imports = [
    ./boot.nix
    ./dockcheck.nix
    ./packages.nix
    ./services.nix
    ./settings.nix
    ./zfs.nix
  ];

  networking.hostName = "tartarus";
  networking.networkmanager.enable = true;

  # Container ports (docker suite in hosts/tartarus/containers):
  # ddns-updater, nextcloud, calibre, qbittorrent/gluetun, jellyfin,
  # flaresolverr, sonarr, prowlarr, audiobookshelf, immich, minecraft, radarr.
  networking.firewall.allowedTCPPorts = [
    2049 # nfsd (clients: styx, elysium, erebus mount /fshore over NFS)
    111 # rpcbind (NFSv3 portmap for mountd lookups)
    8000
    8080
    8083
    8088
    8096
    8191
    8989
    9696
    13378
    2283
    25565
    7878
  ];
  networking.firewall.allowedUDPPorts = [ 111 6881 40000 ]; # rpcbind + gluetun VPN + qBittorrent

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
