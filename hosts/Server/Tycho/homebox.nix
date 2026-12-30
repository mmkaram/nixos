{ ... }:
{
  services.homebox = {
    enable = true;

    settings = {
      # Only cloudflared (or an SSH port forward) can reach the backend.
      HBOX_WEB_HOST = "127.0.0.1";
      HBOX_WEB_PORT = "7745";

      HBOX_OPTIONS_HOSTNAME = "homebox.mmkaram.dev";
      HBOX_OPTIONS_TRUST_PROXY = "true";

      # First account: temporarily set this to "true" with the ingress below
      # commented out. Rebuild, then register through an SSH port forward:
      #   ssh -L 7745:127.0.0.1:7745 dd0k@Tycho
      # Open http://127.0.0.1:7745 on your computer. After registering, restore
      # "false", uncomment the ingress, and rebuild before publishing DNS.
      HBOX_OPTIONS_ALLOW_REGISTRATION = "true";

      # Manage updates through nixpkgs; do not send optional usage analytics.
      HBOX_OPTIONS_GITHUB_RELEASE_CHECK = "false";
      HBOX_OPTIONS_ALLOW_ANALYTICS = "false";
    };
  };
}
