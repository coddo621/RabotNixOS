{ config, pkgs, ... }:

{
  imports = [
    ./services
    ./hardware-configuration.nix
  ];

  time.timeZone = "Europe/Zagreb";
  console.keyMap = "croat";

  security.rtkit.enable = true;

  programs.zsh.enable = true;

  security.pam.services.login.kwallet.enable = true;

  services.udisks2.enable = true;
  services.gvfs.enable = true;
}

