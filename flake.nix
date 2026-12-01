{
  description = "Unified Nix-based personal infrastructure across Darwin, NixOS, and WSL";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    tailscale.url = "github:tailscale/tailscale";
    niri.url = "github:niri-wm/niri";
    lan-mouse.url = "github:feschber/lan-mouse";
    noctalia.url = "github:noctalia-dev/noctalia";
    agenix.url = "github:ryantm/agenix";
    nix-darwin.url = "github:lnl7/nix-darwin/nix-darwin-25.05";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    nvfetcher = {
      url = "github:berberman/nvfetcher";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = inputs @ { self, nixpkgs, unstable, nixos-wsl, home-manager, tailscale, lan-mouse, agenix, vscode-extensions, nvfetcher, flake-utils, ... }:
  let
    systemOutputs = 
      flake-utils.lib.eachDefaultSystem (system:
        let
	  pkgs = import nixpkgs {
	    inherit system;
	    config.allowUnfree = true;
	  };
	in
        {
	  devshells = {
	  };

	  apps = {
	    nvfetcher = {
	      type = "app";
	      program = 
	        "${inputs.nvfetcher.packages.${system}.default}/bin/nvfetcher";
	    };
	  };
	}
      );
  in
  {
    inherit (systemOutputs) apps devShells;

    homeManagerModules = {
      default =
        { config, lib, pkgs, username, homeDirectory, ... }:
        {
          imports = [
            ./modules/home/home.nix
          ];

          home.username = username;
          home.homeDirectory = homeDirectory;
          home.stateVersion = "25.05";
        };
    };

    nixosConfigurations.nixos-wsl = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit inputs;
	hostname = "nixos-wsl";
      };
      modules = [
        nixos-wsl.nixosModules.default
        ./hosts/nixos-wsl/configuration.nix
	home-manager.nixosModules.home-manager
      ];
    };

    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit inputs; 
        hostname = "nixos-desktop";
      };
      modules = [
        ./hosts/nixos-desktop/configuration.nix
        home-manager.nixosModules.home-manager
      ];
    };

    nixosConfigurations.nixos-rpi = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      specialArgs = {
        inherit inputs;
        hostname = "nixos-rpi";
      };
      modules = [
        ./hosts/nixos-rpi/configuration.nix
        home-manager.nixosModules.home-manager
      ];
    };

    darwinConfigurations."darwin-air" = inputs.nix-darwin.lib.darwinSystem {
      system = "aarch64-darwin";
      specialArgs = {
        inherit inputs;
        hostname = "darwin-air";
      };
      modules = [
        ./hosts/darwin-air/configuration.nix
        home-manager.darwinModules.home-manager
	({ pkgs, ... }: {
          nixpkgs.overlays = [
	    vscode-extensions.overlays.default
	  ];
	})
      ];
    };
  };
}

