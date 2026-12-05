{ pkgs, ... }:

{
  imports = [
    ./services
    ./hardware-configuration.nix
  ];

  time.timeZone = "Europe/Zagreb";
  console.keyMap = "croat";
  programs.zsh.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
}

