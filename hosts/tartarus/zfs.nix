{ ... }:

{
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.forceImportRoot = false; # root isn't on ZFS
  networking.hostId = "0e4ebf68";
  services.zfs.autoScrub.enable = true;
}