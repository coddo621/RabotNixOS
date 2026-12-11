{ pkgs, ... }:

{
  services.displayManager.ly = {
    enable = true;
    package = pkgs.ly;
    settings = {
      allow_empty_password = false;
      animation = "gameoflife"; # Options: matrix, doom, colormix, fire, none
      animation_frame_delay = 1;
      animation_timeout_sec = 0;
      asterisk = "*";
      auth_fails = 3;
      battery_id = "BAT1";
      session_log = "/tmp/ly-session.log";
    };
    
    x11Support = true;
  };
}