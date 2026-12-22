Styx is a baseline setup for NixOS with Umbriel as the desktop environment and Noctalia shell.

Styx is a personal-use project that includes a host of gaming applications, a few art and music applications, and encoding software.

![](https://files.catbox.moe/qzum7b.png)
Wallpaper Artist: Poupée [@capo_sung](https://linktr.ee/capo_sung) - Wallpaper [Link](https://files.catbox.moe/h41he5.png)

-- Install NixOS Plasma LTS

*Required* Ensure you've checked "Allow unfree software" during install

*Recommended* Use btrfs instead of ext4

-- Once installed, reboot

-- Execute ```nixos-generate-config```

*Important* - Generating a hardware config should be done before your first rebuild

-- Modify /etc/nixos/configuration.nix

```
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    neovim
    git
    kitty
  ];
 ```

You can ignore the filesystems, these are personal and left here as examples

``` 
#  fileSystems."/fshore" = {
#    device = "192.168.50.39:/fshore";
#    fsType = "nfs";
#    options = [ "x-systemd.automount" "noauto" ];
#  };
 
#  fileSystems."/home/loon/backup" = {
#    device = "/dev/sda1";
#    fsType = "ntfs";
#    options = [ "uid=1000" "gid=100" "umask=0077" ];
#  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Cachix
  nix.settings.extra-substituters = [ "https://noctalia.cachix.org" ];
  nix.settings.extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  nix.settings.substituters = [ "https://cache.nixos-cuda.org" ];
  nix.settings.trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
 ```

-- Execute ```nixos-rebuild switch``` to activate the changes
 
 *Important* - without the Cachix entries, any rebuild will take an extremely long time as CUDA libraries will be built from source
          CUDA is required for the NVENC codecs on Nvidia GPUs

```mkdir ~/styx ; cd ~/styx```

```git clone https://codeberg.org/alaserloon/dotfiles.git ~/styx```

*Important* 

-- Copy your generated hardware-configuration.nix to ~/styx/hosts/styx/ overwriting the existing one.

```cp /etc/nixos/hardware-configuration.nix ~/styx/hosts/styx/```

```nixos-rebuild switch --flake ~/styx#styx```

*Tip* - You can use the following command to find and replace all instances of ``styx`` (hostname) and ``loon`` (username) with your own using the following commands.

```find . -name "*.nix" -exec sed -i 's/styx/yourhostnamehere/g' {} \;```

```find . -name "*.nix" -exec sed -i 's/loon/yourusernamehere/g' {} \;```

Don't forget to change the directory names too, as this only edits the names in the nix files and not your directory tree.

-- Once the rebuild switch is completed, you will still be on Plasma. 
You can reboot or logout of Plasma to return to the greeter and login to Styx.

-- Multi-host layout

All four systems live on `main`, one user directory each:

| Host | User(s) | Notes |
|---|---|---|
| styx | loon | Personal desktop; umbriel DE, noctalia shell |
| elysium | lizzy (loon admin) | Desktop; config applied from lizzy's 12-21 backup on fshore |
| erebus | ellie (loon admin) | Desktop; noctalia-greeter, umbriel as default session |
| tartarus | loon | Headless server (osman.wtf); docker suite + zpool |

Each user keeps their desktop, shell, and app configs under `users/<name>/`:

- `desktop/niri/` — backup compositor config; umbriel is the primary DE, niri only exists in case umbriel ever becomes inaccessible
- `desktop/umbriel/` — umbriel DE config: tomls plus per-user shader sets
- `programs/noctalia/` — noctalia shell config.toml
- `shell/` — fish (aliases differ per user), bash, helix, zellij, kitty

Tartarus is loon-only and headless, so it imports loon's shell modules directly (`../loon/shell/bash.nix`, fish, helix, zellij) instead of carrying copies; its user directory holds just the server entry point (shell imports plus `.bin/` script wiring via `home.file`).

Shared app configs stay in top-level `programs/`: obs, sonora, spicetify, thunar, steam, sunshine, llama-cpp, luciole.

-- Tartarus migration plan (Ubuntu → NixOS)

osman.wtf runs Ubuntu until cutover:

- Install NixOS onto the NVMe side-by-side: p1 ESP (vfat), p2 ext4 root. The Ubuntu sdc stays as fallback until NixOS is stable; Ubuntu will be retired eventually.
- systemd-boot for the bootloader.
- fshore zpool and its NFS export to 192.168.50.0/24 are preserved — styx mounts fshore over NFS (hostId `0e4ebf68`, autoScrub enabled). media-pool retires.
- `hosts/tartarus/hardware-configuration.nix` device paths are guesses; swap in real UUIDs after install.
- Docker suite lives in `hosts/tartarus/containers/`: master `docker-compose.yml` wires jellyfin (8096), immich (2283, plus redis and ML), nextcloud (8080, plus mariadb); per-service dirs cover audiobookshelf, calibre, ddns-updater, downloader (gluetun + qbittorrent), minecraft-java, and starr (radarr/sonarr/prowlarr/flaresolverr). Deploy by copying the suite to `~/Docker/` on tartarus; paths are loon-relative. The PUID/PGID inconsistency between services (qbittorrent 1026/101 vs starr 1000/1000) is preserved verbatim from the running Ubuntu setup.
- Bin scripts live in `hosts/tartarus/bin/` (11 files: cleanup scripts, hbclidir, restore-alias, dockstart, nvenc/x265 encode profiles) and are wired into loon's `.bin/` via `home.file`. A backup copy sits at `/fshore/backups/bin`.
- `hosts/tartarus/dockcheck.nix` packages mag37/dockcheck (v0.8.4) as the `dockcheck` command — checks running containers for image updates and can apply them; its runtime deps regctl and jq are in packages.nix.
- Native services still to port at cutover: bazarr (`/opt/bazarr`), readarr (`/opt/Readarr`), calibre-server (books on fshore), enshrouded game server, minecraft run.sh, noip2, samba, nordvpn/openvpn, postfix, ufw → firewall, earlyoom.
- The Ubuntu account is `troy`; the NixOS account is `loon` — use the sed rename trick above to move configs over.

-- Notes

- Stale branches `origin/elysium-setup` and `origin/niri-migrated` predate the consolidation onto `main` and can be deleted.
- Home-manager keeps backups of overwritten files with extension `.hm-bak`.
