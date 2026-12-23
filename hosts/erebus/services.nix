{ config, pkgs, ... }:

{

  hardware = {
    enableAllFirmware = true;
    graphics.enable = true;
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      package = pkgs.bluez;
    };
    opentabletdriver.enable = true;
    uinput.enable = true;
  };

  services = {
    openssh = {
      enable = true;
      openFirewall = true;
    };

    xserver = {
      enable = true;
      videoDrivers = [ "nvidia" ];
      xkb = {
        layout = "us";
        variant = "";
      };
    };
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
    displayManager.noctalia-greeter = {
      enable = true;
      settings = {
        session.default = "umbriel";
        user = "ellie";
      };
    };
    power-profiles-daemon.enable = true;
    upower.enable = true;
    flatpak.enable = true;
    gvfs.enable = true; # Mount, trash, and other functionalities
    tumbler.enable = true; # Thumbnail support for images
  };

  security.rtkit.enable = true;

}