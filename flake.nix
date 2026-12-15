{
  description = "mmkaram's config flake";

  # CUDA builds fail/take forever on Tycho
  nixConfig = {
    extra-substituters = [ "https://cache.nixos-cuda.org" ];
    extra-trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    hermes-agent.url = "github:NousResearch/hermes-agent";
    inputs.joplin-hermes = {
      url = "git+https://git.mmkaram.dev/mmkaram/joplin-hermes.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-dokploy = {
      url = "github:el-kurto/nix-dokploy";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    monocoque = {
      url = "git+https://git.mmkaram.dev/mmkaram/monocoque.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixos-hardware,
      agenix,
      ...
    }@inputs:
    {
      nixosConfigurations.Rocinante = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./hosts/Desktop/Rocinante/configuration.nix
          agenix.nixosModules.default
          inputs.home-manager.nixosModules.default
          nixos-hardware.nixosModules.framework-amd-ai-300-series
        ];
      };
      nixosConfigurations.Medina = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./hosts/Desktop/Medina/configuration.nix
          agenix.nixosModules.default
          inputs.home-manager.nixosModules.default
        ];
      };
      nixosConfigurations.Tycho = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./hosts/Server/Tycho/configuration.nix
          agenix.nixosModules.default
          inputs.home-manager.nixosModules.default
          inputs.monocoque.nixosModules.default
        ];
      };
    };
}
