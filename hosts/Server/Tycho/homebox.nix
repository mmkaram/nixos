{ ... }:
{
  services.homebox = {
    enable = true;

    settings = {
      HBOX_WEB_HOST = "127.0.0.1";
      HBOX_WEB_PORT = "7745";

      HBOX_OPTIONS_HOSTNAME = "homebox.mmkaram.dev";
      HBOX_OPTIONS_TRUST_PROXY = "true";

      HBOX_OPTIONS_ALLOW_REGISTRATION = "true";

      # Manage updates through nixpkgs; do not send optional usage analytics.
      HBOX_OPTIONS_GITHUB_RELEASE_CHECK = "false";
      HBOX_OPTIONS_ALLOW_ANALYTICS = "false";
    };
  };
}
