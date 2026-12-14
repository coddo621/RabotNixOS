{ inputs, pkgs, ... }:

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

  hardware.asus-numberpad-driver = {
    enable = true;
    layout = "up5401ea";
    wayland = true;
    runtimeDir = "/run/user/1000/";
    dbusSessionBusAddress = "unix:path=/run/user/1000/bus";
    waylandDisplay = "wayland-1";
    ignoreWaylandDisplayEnv = false;
    defaultConfig = {
      main = {

      };
    };
  };
}

