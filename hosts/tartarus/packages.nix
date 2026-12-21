{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    docker
    docker-compose
    git
    jq
    lzop
    nfs-utils
    nvme-cli
    parted
    restic
    tmux
    wget
    zfs
  ];
}