{ pkgs, ... }:

{

  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  environment.systemPackages = with pkgs; [
    alacritty
    bibata-cursors
    bluez
    cudatoolkit
    curl
    fuzzel
    equibop
    git
    gpu-screen-recorder-gtk
    krita
    pkgs.logmein-hamachi
    pkgs.noctalia
    mako
    neovim
    tree
    vim
    wget
    wl-clipboard
    xwayland-satellite
  ];
}