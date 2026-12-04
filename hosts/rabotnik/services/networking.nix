{ ... }:

{
  networking = {
    hostName = "rabotnik";

    networkmanager = {
      enable = true;
    };

    firewall = {
      enable = true;
      allowPing = false;
    };
  };
}