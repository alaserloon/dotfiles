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

  home.file = {
    ".bin/cleanup.sh".source = ../../hosts/tartarus/bin/cleanup.sh;
    ".bin/cleanupavi.sh".source = ../../hosts/tartarus/bin/cleanupavi.sh;
    ".bin/cleanuprmike.sh".source = ../../hosts/tartarus/bin/cleanuprmike.sh;
    ".bin/cleanuprold.sh".source = ../../hosts/tartarus/bin/cleanuprold.sh;
    ".bin/cleanupr.sh".source = ../../hosts/tartarus/bin/cleanupr.sh;
    ".bin/hbclidir.sh".source = ../../hosts/tartarus/bin/hbclidir.sh;
    ".bin/restore-alias.sh".source = ../../hosts/tartarus/bin/restore-alias.sh;
    ".bin/dockstart".source = ../../hosts/tartarus/bin/dockstart;
    ".bin/nvenc_h265.json".source = ../../hosts/tartarus/bin/nvenc_h265.json;
    ".bin/nvenc_h265_10bit.json".source = ../../hosts/tartarus/bin/nvenc_h265_10bit.json;
    ".bin/x265_10bit.json".source = ../../hosts/tartarus/bin/x265_10bit.json;
  };
}