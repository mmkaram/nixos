{ inputs, pkgs, ... }:
{
  imports = [
    inputs.hermes-agent.nixosModules.default
    inputs.joplin-hermes.nixosModules.default
  ];

  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;
    extraPackages = with pkgs; [
      tigervnc
      xfwm4
      xfce4-panel
      xfdesktop
      xfce4-settings
      xfce4-terminal
      xauth
      xdpyinfo
      setxkbmap
      xprop
      xset
      xsetroot
      dbus
    ];
    package = inputs.hermes-agent.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
      version = "1.0.4";
      distance = 133;
    };
    settings = {
      model.provider = "openai-codex";
      model.model = "gpt-6.1-terra";
      terminal.backend = "local";
      browser.executable_path = "${pkgs.chromium}/bin/chromium";
      webapp = {
        enabled = true;
        host = "127.0.0.1";
        port = 9120;
        public_url = "https://hermes.mmkaram.dev";
        plugins.enabled = [ "memory-wiki" ];
      };
      dashboard.oauth.client_id = "agent:cmxpdfigy000kta02i7o895lp";
      fallback_providers = [
        {
          provider = "custom";
          model = "qwen3.5-hermes:9b-64k";
          base_url = "http://127.0.0.1:11434/v1";
        }
      ];

    };
    environmentFiles = [ "/var/lib/hermes/messaging.env" ];

  };

  services.hermes-joplin.enable = true;

  # Agent screen configuration
  programs.nix-ld.enable = true;

  programs.nix-ld.libraries = with pkgs; [
    libx11
    libxtst
    libxrandr
    libxi
    libxcursor
    libxext
    libxfixes
    libxkbcommon
    at-spi2-core
    glib
    gtk3
    dbus
    libGL
    stdenv.cc.cc.lib
  ];

  environment.systemPackages = with pkgs; [
    tigervnc
    xfwm4
    xfce4-panel
    xfdesktop
    xfce4-settings
    xfce4-terminal
    xauth
    xdpyinfo
    setxkbmap
    xprop
    xset
    xsetroot
    dbus
  ];

}
