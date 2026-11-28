{ pkgs, ... }:

{
  services.jellyfin = {
    enable = true;
    openFirewall = true;

    cacheDir = "/srv/library/jellyfin-cache";
  };

  # Only directories need to be writable for Jellyfin to create sidecar
  # subtitles. Never change media files: they may be hardlinked to torrents.
  systemd.services.jellyfin-subtitle-directory-acls = {
    description = "Grant Jellyfin access to subtitle directories";
    unitConfig.RequiresMountsFor = [ "/srv/library" ];
    serviceConfig.Type = "oneshot";
    path = [ pkgs.acl pkgs.findutils pkgs.gnugrep pkgs.coreutils ];
    script = ''
      set -eu
      for root in /srv/library/fMovies /srv/library/movies /srv/library/fShows /srv/library/shows; do
        if [ ! -d "$root" ]; then
          echo "Missing Jellyfin library: $root" >&2
          exit 1
        fi
        find -P "$root" -xdev -type d -exec ${pkgs.runtimeShell} -c '
          for dir do
            acl=$(getfacl -cp -- "$dir") || exit 1
            # Recalculating an ACL mask could grant other users or groups
            # permissions they currently lack. Leave those cases for review.
            if printf "%s\n" "$acl" | grep -q "#effective:"; then
              echo "Skipping directory with masked ACL entries: $dir" >&2
              continue
            fi
            if printf "%s\n" "$acl" | grep -qx "user:jellyfin:rwx"; then
              continue
            fi
            setfacl -m u:jellyfin:rwx -- "$dir" || exit 1
          done
        ' sh {} +
      done
    '';
  };

  systemd.timers.jellyfin-subtitle-directory-acls = {
    description = "Refresh Jellyfin subtitle directory access";
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "1min";
      OnUnitInactiveSec = "1min";
    };
  };

  environment.systemPackages = with pkgs; [
    python3
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
  ];
}
