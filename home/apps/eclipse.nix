{ pkgs, ... }:
#DONE
{
  programs.eclipse = {
    enable = true;
    package = pkgs.eclipses.eclipse-java;
    jvmArgs = [];
    plugins = [];
    enableLombok = false;
  };
}