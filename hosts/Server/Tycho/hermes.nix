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
      model.model = "gpt-6-sol";
      terminal.backend = "local";
      browser.executable_path = "${pkgs.chromium}/bin/chromium";
    };
    environmentFiles = [ "/var/lib/hermes/messaging.env" ];
  };

  services.hermes-joplin.enable = true;
}
