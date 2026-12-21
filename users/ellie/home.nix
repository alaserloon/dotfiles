{ pkgs, lib, inputs, ... }:

let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.system};
in

{
  imports = [
    ./niri.nix
    ./thunar.nix
    ./desktop/umbriel
    ./programs/noctalia
    ./shell/kitty.nix
    ./shell/bash.nix
    ./shell/fish
    ./shell/helix
    ./shell/zellij
    ../../programs/luciole/luciole.nix
  ];

  home.username = "ellie";
  home.homeDirectory = "/home/ellie";

  home.pointerCursor = {
    name = "Bibata-Modern-Ice";
    size = 22;
    package = pkgs.bibata-cursors;
    enable = true;
    x11.enable = true;
    gtk.enable = true;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  wayland.windowManager.niri.enable = true;
  wayland.windowManager.niri.package = pkgs.niri;

  home.packages = with pkgs; [
    alacritty
    bash
    bat
    btop
    eza
    fd
    fish
    fuzzel
    fzf
    gh
    git
    imv
    jq
    kdePackages.kate
    kitty
    krita
    lazygit
    mako
    nautilus
    pkgs.atuin
    pkgs.direnv
    pkgs.lutris
    pkgs.qbittorrent
    pkgs.vlc
    prismlauncher
    ripgrep
    starship
    unzip
    yazi
    zoxide
  ];

  programs.bat.enable = true;
  programs.eza.enable = true;
  programs.fd.enable = true;
  programs.fzf.enable = true;
  programs.gh.enable = true;
  programs.jq.enable = true;
  programs.lazygit.enable = true;
  programs.ripgrep.enable = true;
  programs.spicetify = {
    enable = true;
    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      hidePodcasts
      shuffle
    ];
    enabledCustomApps = with spicePkgs.apps; [
      marketplace
    ];
    theme = spicePkgs.themes.comfy;
    colorScheme = "catppuccin-mocha";
  };
  programs.starship.enable = true;
  programs.yazi.enable = true;
  programs.yazi.shellWrapperName = "yy";
  programs.zoxide.enable = true;

  home.activation.flatpakSetup = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ${pkgs.flatpak}/bin/flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    ${pkgs.flatpak}/bin/flatpak install --user -y flathub fr.handbrake.ghb || true
    ${pkgs.flatpak}/bin/flatpak install --user -y flathub org.vinegarhq.Sober || true
    ${pkgs.flatpak}/bin/flatpak install --user -y flathub net.clonehero.CloneHero || true
    ${pkgs.flatpak}/bin/flatpak install --user -y flathub com.stremio.Stremio || true
    ${pkgs.flatpak}/bin/flatpak install --user -y com.heroicgameslauncher.hgl || true
    ${pkgs.flatpak}/bin/flatpak install --user -y flathub com.usebottles.bottles || true
  '';

  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      niri = {
        default = [ "gnome" "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      };
      common = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "dev.noctalia.luciole.desktop" ];
    };
  };

  home.sessionVariables = {
    CLUTTER_BACKEND = "wayland";
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Umbriel";
    DISPLAY = ":0";
  };

  programs.home-manager.enable = true;
  nixpkgs.config.allowUnfree = true;

  home.stateVersion = "25.11";

}

