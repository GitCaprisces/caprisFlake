{
  description = "Nixos flake thinkpad config";

  inputs = {
    # Rama de nix pkgs
    nixpkgs.url = "github:NixOs/nixpkgs/nixos-unstable";
    # Configuraciones para hardware
    nixos-hardware.url = "github:NixOs/nixos-hardware/master";
    # Input de home-manager
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    # Input de Stylix para personalizacion (deshabilitado)
    # stylix = {
    #   url = "github:nix-community/stylix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # Input para noctalia v5
    # };
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole = {
      url = "github:noctalia-dev/luciole/cachix";
    };

  };

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };
  outputs = { self, nixpkgs, nixos-hardware, home-manager, ... }@inputs: {
    nixosConfigurations = {
      capriLap = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          # stylix.nixosModules.stylix

          nixos-hardware.nixosModules.lenovo-thinkpad-t480s
          ./profiles/capriLap/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.capris = ./home-manager/home.nix;
          }
        ];
      };
      testing = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          # stylix.nixosModules.stylix

          nixos-hardware.nixosModules.lenovo-thinkpad-t480s
          ./profiles/testing/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.capris = ./home-manager/home.nix;
          }
        ];
      };
      # capriDesk = nixpkgs.lib.nixosSystem {
      # system = "x86_64-linux";
      # modules = [
      # stylix.nixosModules.stylix

      # ./profiles/capriDesk/configuration.nix
      # home-manager.nixosModules.home-manager
      # {
      # home-manager.useGlobalPkgs = true;
      # home-manager.useUserPackages =  true;
      # home-manager.users.caprisces = ./home-manager/homeDesk.nix;
      # }
      # ];
      # };
    };
  };
}
