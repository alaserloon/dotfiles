{ inputs, pkgs, ... }:

let
  python3-tk = pkgs.python3.withPackages (ps: [ ps.tkinter ]);
in
{

  fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

  environment.systemPackages = with pkgs; [
    alacritty
    bibata-cursors
    bluez
    cabextract
    curl
    ffmpeg
    fuzzel
    git
    gpu-screen-recorder-gtk
    grim
    imv
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    just
    mako
    ncdu
    neovim
    pkgs._7zip-zstd
    pkgs.appimage-run
    pkgs.crush
    pkgs.umu-launcher
    pulseaudio
    python3-tk  # Replaces python3 with tkinter support
    radicle-node
    satty
    slurp
    tmux
    tree
    vim
    wget
    winetricks
    wl-clipboard
    xwayland-satellite
  ];
}
