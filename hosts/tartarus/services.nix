{ config, pkgs, ... }:

{
  services = {
    openssh = {
      enable = true;
      openFirewall = true;
    };

    nfs.server = {
      enable = true;
      createMountPoints = true;
      exports = {
        "/fshore" = {
          "192.168.50.0/24" = [ "rw" ];
        };
      };
    };
  };

  virtualisation.docker.enable = true;

  services.tailscale.enable = true;
}