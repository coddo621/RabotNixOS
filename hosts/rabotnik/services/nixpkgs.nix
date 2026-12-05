{ inputs, ... }:

{
  nixpkgs = {
    config = {
      allowUnfree = true;
      permittedInsecurePackages = ["openssl-1.1.1w"];
    };

    overlays = [
      inputs.nix-vscode-extensions.overlays.default
    ];
  };
}