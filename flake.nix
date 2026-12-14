
{
  description = "Main Robotic Šlave (MRŠ)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    areofyl-fetch.url = "github:areofyl/fetch";

    asus-numberpad-driver = {
      url = "github:asus-linux-drivers/asus-numberpad-driver/v7.3.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{
    nixpkgs,
    nixpkgs-unstable,
    home-manager,
    asus-numberpad-driver,
    ...
  }: {
    nixosConfigurations.rabotnik = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs;
      };

      modules = [
        ./hosts/rabotnik/configuration.nix

        # ASUS NumberPad driver and unstable packages overlay
        {
          nixpkgs.overlays = [
            (final: prev: {
              unstable = import nixpkgs-unstable {
                system = final.stdenv.hostPlatform.system;
                config = final.config;
              };
            })

            asus-numberpad-driver.overlays.default
          ];
        }

        # ASUS NumberPad NixOS module
        asus-numberpad-driver.nixosModules.default

        # Home Manager
        home-manager.nixosModules.home-manager

        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.extraSpecialArgs = {
            inherit inputs;
          };

          home-manager.users.coddo = import ./home/coddo.nix;
        }
      ];
    };
  };
}
