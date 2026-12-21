{ ... }:

{
  fileSystems."/fshore" = {
    device = "fshore";
    fsType = "zfs";
    options = [ "zfsutil" ];
  };
}