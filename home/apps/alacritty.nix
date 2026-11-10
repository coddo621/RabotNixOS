{ pkgs, ... }:
#DONE
{
  programs.alacritty = {
    enable = true;
    package = pkgs.alacritty;

    settings = {
      general = {
        import = [];
        live_config_reload = true;
        ipc_socket = true;
      };

      env = {};
      
      window = {
        dimensions = {
          columns = 120;
          lines = 35;
        };

        padding = {
          x = 12;
          y = 12;
        };

        dynamic_padding = true;
        decorations = "Full";
        opacity = 1;
        blur = false;
        dynamic_title = true;
        decorations_theme_variant = "None";
        resize_increments = false;
        option_as_alt = "None";
        level = "Normal";
      };

      scrolling = {
        history = 100000;
        multiplier = 3;
      };

      font = {
        normal = {
          family = "JetBrains Mono";
          style = "Regular";
        };

        bold = {
          family = "JetBrains Mono";
          style = "Bold";
        };

        italic = {
          family = "JetBrains Mono";
          style = "Italic";
        };

        bold_italic = {
          family = "JetBrains Mono";
          style = "Bold Italic";
        };
        
        size = 12.0;

        offset = {
          x = 0;
          y = 0;
        };

        glyph_offset = {
          x = 0;
          y = 0;
        };

        builtin_box_drawing = true;
      };

      colors = {
        primary = {
          background = "#24291d";
          foreground = "#d6d8b8";
          dim_foreground = "#a4a889";
          bright_foreground = "#f0f0d0";
        };

        cursor = {
          text = "#24291d";
          cursor = "#b0b78a";
        };

        vi_mode_cursor = {
          text = "#24291d";
          cursor = "#b0b78a";
        };

        selection = {
          text = "#f0f0d0";
          background = "#626b3d";
        };

        search = {
          matches = {
            foreground = "#24291d";
            background = "#a0a879";
          };

          focused_match = {
            foreground = "#24291d";
            background = "#d0bd83";
          };
        };

        normal = {
          black = "#24291d";
          red = "#a45b50";
          green = "#87945b";
          yellow = "#b0a16a";
          blue = "#788b9b";
          magenta = "#99809b";
          cyan = "#789b91";
          white = "#d6d8b8";
        };

        bright = {
          black = "#555b43";
          red = "#c47768";
          green = "#a8b878";
          yellow = "#d0bd83";
          blue = "#9aafbd";
          magenta = "#b69bb5";
          cyan = "#99b9aa";
          white = "#f0f0d0";
        };

        dim = {
          black = "#20251a";
          red = "#79483f";
          green = "#667247";
          yellow = "#887b50";
          blue = "#5e7180";
          magenta = "#79677b";
          cyan = "#607e75";
          white = "#a4a889";
        };

        line_indicator = {
          foreground = "#f0f0d0";
          background = "#626b3d";
        };

        footer_bar = {
          foreground = "#d6d8b8";
          background = "#353c27";
        };
      };

      cursor = {
        style = {
          shape = "Beam";
          blinking = "Off";
        };

        vi_mode_style = "None";
        unfocused_hollow = true;
        thickness = 0.15;
      };

      selection = {
        save_to_clipboard = true;

      };

      terminal = {
        shell = {
          program = "${pkgs.zsh}/bin/zsh";
          args = [ "-l" ];
        };

        osc52 = "OnlyCopy";
      };

      mouse = {
        hide_when_typing = true;
      };

      hints = {
        alphabet = "jfkdls;ahgurieowpq";

        enabled = [
          {
            command = "xdg-open";
            hyperlinks = true;
            post_processing = true;
            persist = false;

            mouse = {
              enabled = true;
            };

            binding = {
              key = "O";
              mods = "Control|Shift";
            };

            regex = "(ipfs:|ipns:|magnet:|mailto:|gemini://|gopher://|https://|http://|news:|file:|git://|ssh:|ftp://)[^\\u0000-\\u001F\\u007F-\\u009F<>\"\\\\s{-}\\\\^⟨⟩`\\\\\\\\]+";
          }
        ];
      };

      keyboard = {
        bindings = [
          {
            key = "C";
            mods = "Control|Shift";
            action = "Copy";
          }

          {
            key = "V";
            mods = "Control|Shift";
            action = "Paste";
          }

          {
            key = "Plus";
            mods = "Control";
            action = "IncreaseFontSize";
          }
          
          {
            key = "Minus";
            mods = "Control";
            action = "DecreaseFontSize";
          }

          {
            key = "Key0";
            mods = "Control";
            action = "ResetFontSize";
          }

          {
            key = "F11";
            action = "ToggleFullscreen";
          }

          {
            key = "F";
            mods = "Control|Shift";
            action = "SearchForward";
          }

          {
            key = "Space";
            mods = "Control|Shift";
            action = "ToggleViMode";
          }

          {
            key = "N";
            mods = "Control|Shift";
            action = "CreateNewWindow";
          }
        ];
      };

      debug = {
        render_timer = false;
        persistent_logging = false;
        log_level = "Warn";
        renderer = "None";
        print_events = false;
        highlight_damage = false;
        prefer_egl = false;
      };
    };

    theme = null;
    #themePackage = pkgs.alactitty-theme;
    };
}