{ pkgs, ... }:

{
  programs.fzf = {
    enable = true;
    package = pkgs.fzf;
    enableZshIntegration = true;
    
    colors={
      #defined in zsh
    };

    defaultOptions = [];
    defaultCommand = null;
    fileWidgetCommand = null;
    changeDirWidgetCommand = null;
    enableBashIntegration = false;
    enableFishIntegration = false;
    fileWidgetOptions = [];
        
  };
}