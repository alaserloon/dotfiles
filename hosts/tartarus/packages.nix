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
    regctl
    restic
    tmux
    wget
    zfs
    starship
    zoxide
    direnv
    atuin
    eza
    ripgrep
    kitty
  ];
}
