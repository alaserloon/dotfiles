{ pkgs, ... }:

{

  programs = {
    niri.enable = true;
    umbriel.enable = true;
    fish.enable = true;
    xfconf.enable = true;
    gpu-screen-recorder.enable = true;
    firefox = {
      enable = true;
      package = pkgs.firefox;
    };
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc.lib
        zlib
        openssl
        icu
        fontconfig
        freetype
        libGL
        libxkbcommon
        wayland
        libX11
        libXcursor
        libXrandr
        libXi
        libICE
        libSM
        libXext
      ];
    };
  };

  environment.variables = {
    DISPLAY = ":0";
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Umbriel";
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "qt5ct";
    GTK_THEME = "Adwaita-dark";
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "22";
  };

  environment.pathsToLink = [ "/share/umbriel" ];

}