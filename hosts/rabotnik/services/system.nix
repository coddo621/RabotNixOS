{ config, ... }:

{
  system = {
    name = if config.networking.hostName == "" then "unnamed" else config.networking.hostName;
    autoUpgrade = {
      enable = true;
    };

    stateVersion = "26.05";
  };
}