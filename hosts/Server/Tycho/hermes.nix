{ inputs, ... }:
{
  imports = [ inputs.hermes-agent.nixosModules.default ];

  services.hermes-agent = {
    enable = true;
    addToSystemPackages = true;

    # Sign in and select a model with `hermes model` as the hermes user.
    # OAuth credentials live in /var/lib/hermes/.hermes, outside the Nix store.
    settings = {
      model.provider = "openai-codex";
      terminal.backend = "local";
    };
  };
}
