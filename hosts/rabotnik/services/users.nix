{ pkgs, ... }:

{
  users = {
    defaultUserShell = pkgs.zsh;

    users = {
      coddo = {
        isNormalUser = true;
        description = "Coddo";
        shell = pkgs.zsh;

        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };
    };
  };
}