{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "umbriel" = {
        nixos = {
            pkgs,
            lib,
            ...
        }: {
          imports = [
            inputs."umbriel".nixosModules.default
          ];

          programs = {
            umbriel = {
              enable = true;
              portalPackage = null;
            };

            uwsm = {
              waylandCompositors = {
                "umbriel" = {
                  prettyName = "Umbriel";
                  comment = "Umbriel managed by UWSM";
                  binPath = ''${lib.getExe pkgs.umbriel}'';
                };
              };
            };
          };

          xdg = {
            portal = {
              extraPortals = with pkgs; [
                xdg-desktop-portal-umbriel
              ];
            };
          };
        };

        hjem = {
          pkgs,
          lib,
          ...
        }: {
          xdg = {
            config = {
              files = {
                "umbriel/config.toml" = {
                  generator = (pkgs.formats.toml {}).generate "umbriel-config.toml";
                  value = {
                    general = {
                      mod_key = "Alt";
                      show_cheatsheet = false;
                      honor_restored_maximize = true;
                      focus_on_activate = true;
                    };

                    layout = {
                      mode = "dwindle";
                      gap = 20;
                    };

                    workspaces = {
                      back_and_forth = true;
                    };

                    overview = {
                      zoom = 0.5;
                      background_blur = true;
                      workspace_wallpaper = true;
                      shortcuts = true;
                      shortcut_keys = "1234567890";
                    };

                    appearance = {
                      prefer_no_csd = true;
                      border_width = 0;
                      outer_border_width = 0;
                      corner_radius = 24;
                      drag_opacity = 0.97;

                      blur = {
                        enabled = true;
                        optimized = true;
                        passes = 1;
                        radius = 4;
                        noise = 0;
                        saturation = 0.85;
                        brightness = 0.93;
                        contrast = 0.4;
                      };

                      shadow = {
                        enabled = false;
                      };
                    };

                    input = {
                      middle_click_paste = false;

                      keyboard = {
                        layout = "us,ru";
                        options = "grp:caps_toggle";
                        numlock_toggle = true;
                        track_layout = "window";
                      };

                      touchpad = {
                        tap = true;
                        natural_scroll = true;
                        accel_profile = "adaptive";
                        sensitivity = 1.0;
                        disable_while_typing = true;
                      };

                      mouse = {
                        natural_scroll = false;
                        accel_profile = "flat";
                        sensitivity = 0.0;
                      };

                      cursor = {
                        theme = "Bibata-Modern-Amber";
                        size = 20;
                        follows_focus = true;
                        hide_when_typing = true;
                        hide_timeout_ms = 30000;
                      };

                      focus = {
                        follows_mouse = true;
                      };
                    };

                    animation = {
                      enabled = true;
                      duration_ms = 350;
                      curve = "md3_standard";

                      beziers = {
                        md3_standard = [
                          0.2
                          0.0
                          0.0
                          1.0
                        ];

                        md3_decel = [
                          0.05
                          0.7
                          0.1
                          1.0
                        ];

                        md3_accel = [
                          0.3
                          0.0
                          0.8
                          0.15
                        ];

                        menu_decel = [
                          0.1
                          0.95
                          0.1
                          1.0
                        ];

                        menu_accel = [
                          0.3
                          0.0
                          0.7
                          0.15
                        ];
                      };

                      windows_in = {
                        enabled = true;
                        duration_ms = 400;
                        curve = "md3_decel";
                        style = "popin";
                        scale = 0.85;
                      };

                      windows_out = {
                        enabled = true;
                        duration_ms = 300;
                        curve = "md3_accel";
                        style = "fade";
                      };

                      windows_move = {
                        enabled = true;
                        duration_ms = 380;
                        curve = "md3_standard";
                      };

                      workspaces = {
                        enabled = true;
                        duration_ms = 450;
                        curve = "md3_standard";
                      };

                      layers = {
                        enabled = true;
                        duration_ms = 300;
                        curve = "md3_decel";
                      };

                      scratchpad = {
                        enabled = true;
                        duration_ms = 420;
                        curve = "md3_standard";
                        dim = 0.32;
                        scale = 0.95;
                        blur = false;
                        maximize = false;
                        fullscreen = false;
                      };

                      dim_unfocused = {
                        enabled = true;
                        duration_ms = 320;
                        curve = "md3_standard";
                        dim = 0.12;
                      };
                    };

                    keybinds = {
                      "Mod+Return" = {
                        action = "spawn uwsm-app -T";
                        repeat = false;
                      };

                      "Mod+Q" = {
                        action = "window-close";
                        repeat = false;
                      };

                      "Mod+S" = {
                        action = "spawn noctalia msg panel-toggle launcher";
                        repeat = false;
                      };

                      "Mod+F" = {
                        action = "window-toggle-fullscreen";
                        repeat = false;
                      };

                      "Mod+L" = {
                        action = "spawn noctalia msg session lock";
                        repeat = false;
                      };

                      "Mod+Shift+Space" = {
                        action = "window-toggle-floating";
                        repeat = false;
                      };

                      "Mod+Shift+F" = {
                        action = "window-toggle-maximize-to-edges";
                        repeat = false;
                      };

                      "Mod+Shift+S" = {
                        action = "spawn noctalia msg screenshot-region";
                        repeat = false;
                      };

                      "Mod+Shift+P" = {
                        action = "spawn noctalia msg screenshot-fullscreen";
                        repeat = false;
                      };

                      "Mod+Shift+Escape" = {
                        action = "shortcuts-inhibit-toggle";
                        allow_when_inhibited = true;
                        repeat = false;
                      };

                      "Mod+1" = "workspace-switch 1";
                      "Mod+2" = "workspace-switch 2";
                      "Mod+3" = "workspace-switch 3";
                      "Mod+4" = "workspace-switch 4";
                      "Mod+5" = "workspace-switch 5";
                      "Mod+6" = "workspace-switch 6";
                      "Mod+7" = "workspace-switch 7";
                      "Mod+8" = "workspace-switch 8";
                      "Mod+9" = "workspace-switch 9";
                      "Mod+0" = "workspace-switch 10";
                      "Mod+H" = "scratchpad-toggle";

                      "Mod+Shift+1" = "window-move-to-workspace 1";
                      "Mod+Shift+2" = "window-move-to-workspace 2";
                      "Mod+Shift+3" = "window-move-to-workspace 3";
                      "Mod+Shift+4" = "window-move-to-workspace 4";
                      "Mod+Shift+5" = "window-move-to-workspace 5";
                      "Mod+Shift+6" = "window-move-to-workspace 6";
                      "Mod+Shift+7" = "window-move-to-workspace 7";
                      "Mod+Shift+8" = "window-move-to-workspace 8";
                      "Mod+Shift+9" = "window-move-to-workspace 9";
                      "Mod+Shift+0" = "window-move-to-workspace 10";

                      "Mod+Shift+H" = {
                        action = "window-move-to-scratchpad";
                        repeat = false;
                      };

                      "Mod+Tab" = {
                        action = "overview-toggle";
                        repeat = false;
                      };

                      "Mod+WheelUp" = "workspace-next";
                      "Mod+WheelDown" = "workspace-previous";
                      "Mod+MouseForward" = "window-move-to-next-workspace";
                      "Mod+MouseBack" = "window-move-to-previous-workspace";
                      "Mod+MouseMiddle" = "window-toggle-pinned";

                      "XF86MonBrightnessDown" = {
                        action = "spawn noctalia msg brightness-down";
                        allow_when_locked = true;
                      };

                      "XF86MonBrightnessUp" = {
                        action = "spawn noctalia msg brightness-up";
                        allow_when_locked = true;
                      };

                      "XF86AudioRaiseVolume" = {
                        action = "spawn noctalia msg volume-up";
                        allow_when_locked = true;
                      };

                      "XF86AudioLowerVolume" = {
                        action = "spawn noctalia msg volume-down";
                        allow_when_locked = true;
                      };

                      "XF86AudioPlay" = {
                        action = "spawn noctalia msg media toggle";
                        allow_when_locked = true;
                        repeat = false;
                      };

                      "XF86AudioPrev" = {
                        action = "spawn noctalia msg media previous";
                        allow_when_locked = true;
                      };

                      "XF86AudioNext" = {
                        action = "spawn noctalia msg media next";
                        allow_when_locked = true;
                      };

                      "XF86AudioMute" = {
                        action = "spawn noctalia msg volume-mute";
                        allow_when_locked = true;
                        repeat = false;
                      };
                    };
                  };
                };

                "xdg-desktop-portal/umbriel-portals.conf" = {
                  generator = (pkgs.formats.ini {}).generate "umbriel-portals.conf";
                  value = {
                    preferred = {
                      default = "umbriel;gtk";
                      "org.freedesktop.impl.portal.FileChooser" = "termfilechooser";
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "umbriel" = {
        type = "github";
        owner = "noctalia-dev";
        repo = "umbriel";
      };
    };
  };
}
