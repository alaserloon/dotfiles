{ ... }:

{
  fileSystems."/fshore" = {
    device = "192.168.50.39:/fshore";
    fsType = "nfs";
    options = [ "x-systemd.automount" "noauto" "x-systemd.idle-timeout=600" "nofail" "_netdev" ];
  };
}
