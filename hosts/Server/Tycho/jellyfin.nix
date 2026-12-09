{ lib, pkgs, ... }:

{
  services.jellyfin = {
    enable = true;
    openFirewall = true;

    cacheDir = "/srv/library/jellyfin-cache";
  };

  users.users.jellyfin.extraGroups = [ "media" ];
  # The service must see the shared media supplementary group.
  systemd.services.jellyfin.serviceConfig.PrivateUsers = lib.mkForce false;

  environment.systemPackages = with pkgs; [
    python3
    jellyfin
    jellyfin-web
    jellyfin-ffmpeg
  ];
}
