{ inputs, pkgs, ... }:
{
  imports = [ inputs.hermes-agent.nixosModules.default ];

  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;

    # Sign in and select a model with `hermes model` as the hermes user.
    # OAuth credentials live in /var/lib/hermes/.hermes, outside the Nix store.
    settings = {
      model.provider = "openai-codex";
	  model.model = "gpt-6-sol";
      terminal.backend = "local";
	  browser.executable_path = "${pkgs.chromium}/bin/chromium";
    };
	environmentFiles = [
		"/var/lib/hermes/messaging.env"
	];
  };
}
