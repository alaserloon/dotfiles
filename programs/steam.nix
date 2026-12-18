# nixos
{ pkgs, ... }:

{
  hardware = {
    graphics.extraPackages = with pkgs; [
      vulkan-loader
      vulkan-validation-layers
      vulkan-tools
    ];
    xone.enable = true;
    xpad-noone.enable = false; # nixpkgs packaging breaks the modules build on 6.18.57
    steam-hardware.enable = true;
  };

  programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      extraLibraries = p: [ pkgs.millennium p.openssl ];
      extraEnv.MILLENNIUM_RUNTIME_PATH_X64 = "${pkgs.millennium}/lib/libmillennium_x64.so";
      extraProfile = ''
        mkdir -p "$HOME/.local/share/Steam/ubuntu12_64" "$HOME/.local/share/Steam/steamrt64"
        ln -sf ${pkgs.millennium}/lib/libmillennium_bootstrap_hhx64.so "$HOME/.local/share/Steam/ubuntu12_64/libXtst.so.6"
        ln -sf ${pkgs.millennium}/lib/libmillennium_bootstrap_x64.so "$HOME/.local/share/Steam/steamrt64/libXtst.so.6"
      '';
    };
    extraCompatPackages = [
      pkgs.proton-ge-bin
    ];
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };

  programs.gamescope.enable = true;

  environment.systemPackages = with pkgs; [
    protonup-qt
    steam-run
    winetricks
  ];

  environment.variables = {
    PROTON_ENABLE_WAYLAND = "1";
    DXVK_HDR = "1";
  };
}
