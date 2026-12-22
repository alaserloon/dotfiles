{ pkgs, ... }:

# mag37/dockcheck: checks running containers for image updates and optionally
# applies them. The script resolves addons/, notify_templates/, and
# default.config relative to its own directory (ScriptWorkDir), so bin/
# dockcheck points back into the source tree instead of copying it out.
let
  dockcheck = pkgs.stdenv.mkDerivation {
    pname = "dockcheck";
    version = "0.8.4";

    src = pkgs.fetchFromGitHub {
      owner = "mag37";
      repo = "dockcheck";
      rev = "3b092ae3da569fc78d2ae3f338cf2428d6ba41d5"; # v0.8.4
      hash = "sha256-RtLnIpKyxasKJAvhVprjYG310D6PkAZp/aJaKV7oBFw=";
    };

    installPhase = ''
      runHook preInstall
      mkdir -p $out/bin
      ln -s $src/dockcheck.sh $out/bin/dockcheck
      runHook postInstall
    '';
  };
in
{
  environment.systemPackages = [ dockcheck ];
}