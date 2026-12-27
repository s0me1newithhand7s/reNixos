{inputs, ...}: {
  den = {
    aspects = {
      "umbriel" = {
        nixos = {
          pkgs,
          lib,
          ...
        }: {
          imports = [
            inputs."umbriel".nixosModules."default"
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

              config = {
                umbriel = {
                  default = [
                    "umbriel"
                    "gtk"
                  ];

                  "org.freedesktop.impl.portal.FileChooser" = [
                    "termfilechooser"
                  ];
                };
              };
            };
          };
        };

        maid = {pkgs, ...}: {
          file = {
            xdg_config = {
              "umbriel/config.toml" = {
                source = (pkgs.formats.toml {}).generate "umbriel-config.toml" {
                  include = {
                    optional = {
                      files = [
                        "{{xdg_config}}/umbriel/noctalia.toml"
                      ];
                    };
                  };

                  general = {
                    mod_key = "Alt";
                    show_cheatsheet = false;
                    honor_restored_maximize = true;
                    focus_on_activate = true;
                    nvidia_sync_workaround = false;
                    xwayland_native_resolution = true;
                  };

                  layout = {
                    mode = "dwindle";
                    gap = 12;
                    client_maximize = "edges";
                    dwindle = {
                      new_toward_cursor = true;
                    };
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
                    drag_opacity = 1;
                    opaque_fullscreen = false;

                    blur = {
                      enabled = true;
                      passes = 1;
                      radius = 3;
                      noise = 0;
                      saturation = 0.85;
                      brightness = 0.93;
                      contrast = 0.4;
                    };

                    shadow = {
                      enabled = false;
                      offset_x = 0;
                      offset_y = 0;
                    };

                    tab_bar = {
                      height = 22;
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
                      theme = "Bibata-Modern-Ice";
                      size = 24;
                      follows_focus = true;
                      hide_when_typing = true;
                      hide_timeout_ms = 30000;
                    };

                    focus = {
                      follows_mouse = "sloppy";
                    };

                    touch = {
                      enabled = true;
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
                      blur = false;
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

                    "Mod+Backslash" = {
                      action = "spawn noctalia msg caffeine-toggle";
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
                      allow_when_locked = true;
                    };

                    "Mod+Shift+B" = {
                      action = "spawn noctalia msg panel-toggle clipboard";
                      repeat = false;
                    };

                    "Mod+Shift+Escape" = {
                      action = "spawn uwsm stop";
                      repeat = false;
                    };

                    "Mod+1" = "workspace-switch --index 1";
                    "Mod+2" = "workspace-switch --index 2";
                    "Mod+3" = "workspace-switch --index 3";
                    "Mod+4" = "workspace-switch --index 4";
                    "Mod+5" = "workspace-switch --index 5";
                    "Mod+6" = "workspace-switch --index 6";
                    "Mod+7" = "workspace-switch --index 7";
                    "Mod+8" = "workspace-switch --index 8";
                    "Mod+9" = "workspace-switch --index 9";
                    "Mod+0" = "workspace-switch --index 10";

                    "Mod+Shift+1" = "window-move-to-workspace --index 1";
                    "Mod+Shift+2" = "window-move-to-workspace --index 2";
                    "Mod+Shift+3" = "window-move-to-workspace --index 3";
                    "Mod+Shift+4" = "window-move-to-workspace --index 4";
                    "Mod+Shift+5" = "window-move-to-workspace --index 5";
                    "Mod+Shift+6" = "window-move-to-workspace --index 6";
                    "Mod+Shift+7" = "window-move-to-workspace --index 7";
                    "Mod+Shift+8" = "window-move-to-workspace --index 8";
                    "Mod+Shift+9" = "window-move-to-workspace --index 9";
                    "Mod+Shift+0" = "window-move-to-workspace --index 10";

                    "Mod+H" = "scratchpad-toggle";

                    "Mod+Shift+H" = {
                      action = "window-move-to-scratchpad";
                      repeat = false;
                    };

                    "Mod+Tab" = {
                      action = "window-switcher-open";
                      repeat = false;
                    };

                    "Mod+Shift+Tab" = {
                      action = "overview-toggle spread";
                      repeat = false;
                    };

                    "Mod+WheelUp" = "workspace-next";
                    "Mod+WheelDown" = "workspace-previous";
                    "Mod+MouseForward" = "workspace-next";
                    "Mod+MouseBack" = "workspace-previous";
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

                    "XF86AudioMute" = {
                      action = "spawn noctalia msg volume-mute";
                      allow_when_locked = true;
                      repeat = false;
                    };

                    "XF86AudioMicMute" = {
                      action = "spawn noctalia msg volume-mute-input";
                      allow_when_locked = true;
                      repeat = false;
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

                    "XF86AudioStop" = {
                      action = "spawn noctalia msg media stop";
                      allow_when_locked = true;
                      repeat = false;
                    };

                    "XF86AudioPause" = {
                      action = "spawn noctalia msg media pause";
                      allow_when_locked = true;
                      repeat = false;
                    };

                    "XF86AudioRewind" = {
                      action = "spawn noctalia msg media seek -10";
                      allow_when_locked = true;
                    };

                    "XF86AudioForward" = {
                      action = "spawn noctalia msg media seek +10";
                      allow_when_locked = true;
                    };

                    "XF86Search" = {
                      action = "spawn noctalia msg panel-toggle launcher";
                      repeat = false;
                    };

                    "XF86Explorer" = {
                      action = "spawn noctalia msg panel-toggle clipboard";
                      repeat = false;
                    };

                    "XF86Mail" = {
                      action = "spawn noctalia msg panel-toggle notifications";
                      repeat = false;
                    };

                    "XF86HomePage" = {
                      action = "spawn noctalia msg panel-toggle control-center";
                      repeat = false;
                    };

                    "XF86Tools" = {
                      action = "spawn noctalia msg settings-toggle";
                      repeat = false;
                    };

                    "XF86Calculator" = {
                      action = "spawn noctalia msg panel-toggle calculator";
                      repeat = false;
                    };

                    "XF86Cut" = {
                      action = "spawn noctalia msg screenshot-region";
                      repeat = false;
                    };

                    "XF86ScreenSaver" = {
                      action = "spawn noctalia msg session lock";
                      repeat = false;
                    };

                    "XF86Stop" = {
                      action = "spawn noctalia msg notification-dnd-toggle";
                      repeat = false;
                    };

                    "XF86Sleep" = {
                      action = "spawn noctalia msg session lock-and-suspend";
                      repeat = false;
                    };

                    "XF86PowerOff" = {
                      action = "spawn noctalia msg panel-toggle session";
                      repeat = false;
                    };

                    "XF86Away" = {
                      action = "spawn noctalia msg caffeine-toggle";
                      repeat = false;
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
