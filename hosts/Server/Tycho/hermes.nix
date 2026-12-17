{ inputs, pkgs, ... }:
{
  imports = [
    inputs.hermes-agent.nixosModules.default
    inputs.joplin-hermes.nixosModules.default
  ];

  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;
    settings = {
      model.provider = "openai-codex";
      model.model = "gpt-6.1-sol";
      terminal.backend = "local";
      browser.executable_path = "${pkgs.chromium}/bin/chromium";
      webapp = {
        enabled = true;
        host = "127.0.0.1";
        port = 9120;
        public_url = "https://hermes.mmkaram.dev";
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
}
