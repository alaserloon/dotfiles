{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    atuin
    bat
    curl
    direnv
    docker
    docker-compose
    eza
    fd
    fzf
    git
    jq
    kiro-cli
    kitty
    kubectl
    lazygit
    lzop
    newsboat
    nfs-utils
    nvme-cli
    parted
    regctl
    restic
    ripgrep
    starship
    tmux
    wget
    yazi
    zfs
    zoxide
  ];
}