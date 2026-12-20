{
  pkgs,
  config,
  inputs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../../Common/configuration.nix
    ./wiki.nix
    ./torrent.nix
    ./sonarr.nix
    ./seerr.nix
    ./radarr.nix
    ./lidarr.nix
    ./readarr.nix
    ./prowlarr.nix
    ./homepage.nix
    ./vaultwarden.nix
    ./microbin.nix
    ./n8n.nix
    ./navidrome.nix
    ./jellyfin.nix
    ./forgejo.nix
    ./atuin.nix
    ./samba.nix
    ./cockpit.nix
    ./nextcloud.nix
    ./ollama.nix
    ./beszel.nix
    ./conduit.nix
    ./hermes.nix
    inputs.nix-dokploy.nixosModules.dokploy
    inputs.home-manager.nixosModules.default
  ];

  home-manager.users.dd0k = {
    home.stateVersion = "26.05";
    programs.neovim = import ../../../dots/nvim/nvim.nix { inherit pkgs; };
  };

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;

  networking.hostName = "Tycho";

  services.openssh.enable = true;

  services.getty.autologinUser = "dd0k";

  environment.systemPackages = with pkgs; [
    powertop
    linuxKernel.packages.linux_6_12.turbostat
    smartmontools
    tmux
    lazygit
    rtorrent
    neovim
    just
    gh
    (btop.override { cudaSupport = true; })
    duf
    ffmpeg
    fzf
    cloudflared
    wget
    eyed3
  ];

  users.users.mhuq = {
    isNormalUser = true;
    description = "Musa Huq";
    extraGroups = [
      "users"
      "networkmanager"
      "docker"
      "libvirtd"
    ];
    packages = with pkgs; [
      git
      python3
      neovim
      docker
      codex
      grep
      ripgrep
    ];
  };

  users.users.mh0 = {
    isNormalUser = true;
    description = "Mohammed Karam";
    extraGroups = [
      "users"
      "networkmanager"
      "docker"
      "libvirtd"
    ];
    packages = with pkgs; [
      git
      neovim
    ];
  };

  virtualisation.docker.enable = true;
  virtualisation.docker.daemon.settings.live-restore = false;

  services.dokploy = {
    enable = false;

    # TODO: Use agenix
    database.passwordFile = "/var/lib/secrets/dokploy-db-password";

    port = "3100:3000";
  };

  services.uptime-kuma = {
    enable = true;
    settings = {
      PORT = "3001";
    };
  };

  services.immich = {
    enable = true;
    host = "0.0.0.0";
    port = 2283;
    openFirewall = true;
    mediaLocation = "/srv/library/images";
  };

  services.audiobookshelf.enable = true;

  services.syncthing = {
    enable = true;
    dataDir = "/srv/syncthing";
    configDir = "/var/lib/syncthing";
    openDefaultPorts = true;
    settings.gui = {
      user = "dd0k";
      insecureSkipHostcheck = true;
    };
    guiPasswordFile = config.age.secrets.syncthing.path;
  };

  services.monocoque = {
    enable = true;
    port = 4002;
    openFirewall = true;
    dataDir = "/srv/library";
  };

  services.cloudflared = {
    enable = true;

    tunnels.tycho = {
      credentialsFile = config.age.secrets.tycho.path;

      ingress = {
        "home.mmkaram.dev" = "http://127.0.0.1:3002";
        "git.mmkaram.dev" = "http://127.0.0.1:3000";
        "navidrome.mmkaram.dev" = "http://127.0.0.1:4533";
        "jellyfin.mmkaram.dev" = "http://127.0.0.1:8096";
        "atuin.mmkaram.dev" = "http://127.0.0.1:8888";
        "status.mmkaram.dev" = "http://127.0.0.1:3001";
        "wiki.mmkaram.dev" = "http://127.0.0.1:8089";
        "qbt.mmkaram.dev" = "http://10.200.200.2:8080";
        "sonarr.mmkaram.dev" = "http://127.0.0.1:8989";
        "seerr.mmkaram.dev" = "http://127.0.0.1:5055";
        "readarr.mmkaram.dev" = "http://127.0.0.1:8787";
        "prowlarr.mmkaram.dev" = "http://127.0.0.1:9696";
        "lidarr.mmkaram.dev" = "http://127.0.0.1:8686";
        "radarr.mmkaram.dev" = "http://127.0.0.1:7878";
        "immich.mmkaram.dev" = "http://127.0.0.1:2283";
        "vault.mmkaram.dev" = "http://127.0.0.1:8222";
        "audiobook.mmkaram.dev" = "http://127.0.0.1:8000";
        "bin.mmkaram.dev" = "http://127.0.0.1:9090";
        "dokploy.mmkaram.dev" = "http://127.0.0.1:3100";
        "sync.mmkaram.dev" = "http://127.0.0.1:8384";
        "cockpit.mmkaram.dev" = "http://127.0.0.1:9091";
        "monocoque.mmkaram.dev" = "http://0.0.0.0:4002";
        "nextcloud.mmkaram.dev" = "http://127.0.0.1:7645";
        "ai.mmkaram.dev" = "http://127.0.0.1:8081";
        "beszel.mmkaram.dev" = "http://127.0.0.1:8090";
        "conduit.mmkaram.dev" = "http://[::1]:1728";
        "n8n.mmkaram.dev" = "http://127.0.0.1:5678";
        "hermes.mmkaram.dev" = "http://127.0.0.1:9120";
      };

      default = "http_status:404";
    };
  };

  # RAID/Drive
  services.btrfs.autoScrub = {
    enable = true;
    interval = "monthly";
    fileSystems = [ "/srv" ];
  };
  services.smartd = {
    enable = true;
    autodetect = true;
  };
  services.snapper = {
    configs.media = {
      SUBVOLUME = "/srv";
      TIMELINE_CREATE = true;
      TIMELINE_CLEANUP = true;
    };
  };
}
