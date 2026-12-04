{ pkgs, ... }:

let
  cyberReTheme = pkgs.stdenvNoCC.mkDerivation {
    pname = "cyberre-grub-theme";
    version = "1.0";

    src = ../assets/grub_themes/CyberRe/CyberRe;

    installPhase = ''
      mkdir -p $out
      cp -r $src/. $out/
    '';
  };
in

{
  boot = {
    loader = {
      efi = {
        canTouchEfiVariables = true;
      };

      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        useOSProber = false;
        theme = cyberReTheme;
      };
    };
  };
}