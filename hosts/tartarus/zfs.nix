{ ... }:

{
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.forceImportRoot = false; # root isn't on ZFS
  boot.zfs.extraPools = [ "fshore" ];
  networking.hostId = "0e4ebf68";
  services.zfs.autoScrub.enable = true;

  systemd.services.nfs-server = {
    after = [ "zfs-mount.service" ];
    wants = [ "zfs-mount.service" ];
  };

  systemd.services.docker = {
    after = [ "zfs-mount.service" ];
    wants = [ "zfs-mount.service" ];
  };
}
