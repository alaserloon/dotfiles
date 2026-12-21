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
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    SDL_VIDEODRIVER = "wayland";
    XDG_CURRENT_DESKTOP = "Umbriel";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Umbriel";
    QT_QPA_PLATFORM = "wayland";
  };

  environment.pathsToLink = [ "/share/umbriel" ];

}
