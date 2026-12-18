# home-manager
{ inputs, ... }:

{
  imports = [ inputs.sonora.homeManagerModules.default ];

  programs.sonora = {
    enable = true;
    settings = {
      general.provider = "spotify";
      appearance.theme = "noctalia";
    };
  };
}
