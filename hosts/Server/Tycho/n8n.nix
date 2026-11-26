{ ... }:
{
  services.n8n = {
    enable = true;
    openFirewall = false;

    environment = {
      N8N_LISTEN_ADDRESS = "127.0.0.1";
      N8N_PORT = 5678;
      N8N_HOST = "n8n.mmkaram.dev";
      N8N_PROTOCOL = "https";
      N8N_EDITOR_BASE_URL = "https://n8n.mmkaram.dev/";
      N8N_WEBHOOK_URL = "https://n8n.mmkaram.dev/";
      N8N_PROXY_HOPS = 1;
    };
  };

  services.cloudflared.tunnels.tycho.ingress."n8n.mmkaram.dev" = "http://127.0.0.1:5678";
}
