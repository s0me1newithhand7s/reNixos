{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "noctalia" = {
        hjem = {
          osConfig,
          pkgs,
          lib,
          ...
        }: {
          packages = [
            inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default
          ];

          xdg = {
            config = {
              files = {
                "noctalia/config.toml" = {
                  generator = (pkgs.formats.toml {}).generate "config.toml";
                  value = {
                    shell = {
                      app_icon_colorize = true;
                      avatar_path = "/home/hand7s/Pictures/pfp4_mini.jpg";
                      clipboard_enabled = false;
                      corner_radius_scale = 1.5;
                      launch_apps_custom_command = "uwsm-app -- $CMD";
                      time_format = "{:%H:%M}";

                      animation = {
                        enabled = true;
                      };

                      panel = {
                        control_center_placement = "attached";
                        launcher_placement = "floating";
                        launcher_position = "bottom_center";
                        open_near_click_control_center = true;
                      };

                      launcher = {
                        categories = true;
                        show_icons = true;
                        app_grid = true;
                        sort_by_usage = false;
                      };

                      screen_corners = {
                        enabled = true;
                      };

                      shadow = {
                        direction = "down_right";
                      };

                      screenshot = {
                        annotate = true;
                        save_to_file = true;
                        directory = "/home/hand7s/Pictures/Screenshots";
                        copy_to_clipboard = true;
                      };
                    };

                    audio = {
                      enable_overdrive = true;
                    };

                    bar = {
                      default = {
                        capsule = true;
                        padding = 8;
                        position = "right";
                        widget_spacing = 10;

                        monitor = {
                          main = {
                            match = "DP-2";
                            enabled = true;
                          };

                          second = {
                            match = "DP-1";
                            enabled = false;
                          };
                        };

                        start = [
                          "control-center"
                          "workspaces"
                          "media"
                        ];

                        center = [
                          "clock"
                        ];

                        end = [
                          "keyboard_layout"
                          "privacy"
                          "mic"
                          "volume"
                          "spacer"
                          "tray"
                          "notifications"
                        ];
                      };
                    };

                    control_center = {
                      sidebar = "compact";
                      width = 600;
                      hidden_tabs = [
                        "network"
                        "bluetooth"
                        "power"
                        "monitor"
                      ];

                      shortcuts = [
                        {
                          type = "session";
                        }
                      ];
                    };

                    dock = {
                      active_monitor_only = false;
                      auto_hide = true;
                      concave_edge_corners = true;
                      enabled = true;
                      position = "bottom";
                      reserve_space = true;
                      show_running = true;
                      icon_size = 24;
                      main_axis_padding = 8;
                      cross_axis_padding = 4;
                      item_spacing = 4;
                      show_dots = true;
                      launcher_position = "start";
                    };

                    location = {
                      address = "Yelabuga, Tatarstan";
                      sunset = "22:00";
                      sunrise = "08:00";
                    };

                    nightlight = {
                      enabled = true;
                    };

                    notification = {
                      position = "top_right";
                      layer = "overlay";
                    };

                    osd = {
                      position = "top_center";
                      position_vertical = "top_center";
                      orientation = "horizontal";
                      border = true;
                    };

                    lockscreen = {
                      enabled = false;
                    };

                    wallpaper = {
                      enabled = false;
                    };

                    theme = {
                      mode = "dark";
                      source = "custom";
                      custom_palette = "stylix";
                      sync_color_scheme = true;
                      templates = {
                        enable_builtin_templates = true;
                        enable_community_templates = true;
                        builtin_ids = [
                          "gtk3"
                          "gtk4"
                          "ghostty"
                          "qt"
                          "umbriel"
                        ];

                        community_ids = [
                          "bat"
                          "discord"
                          "fcitx5"
                          "eza"
                          "fastfetch"
                          "iamb"
                          "obs"
                          "pi-agent"
                          "starship"
                          "telegram"
                          "ungoogled-chromium"
                          "yazi"
                          "zellij"
                        ];
                      };
                    };

                    weather = {
                      enabled = true;
                      unit = "metric";
                      effects = true;
                    };

                    widget = {
                      clock = {
                        format = "⏱{:%H:%M:%S}";
                        vertical_format = "⏱\n{:%H %M %S}";
                      };

                      mic = {
                        device = "input";
                        type = "volume";
                      };

                      control_center = {
                        custom_image = "/home/hand7s/Pictures/logo.svg";
                      };

                      workspaces = {
                        style = "minimal";
                        show_all_monitors = true;
                        show_labels = true;
                      };

                      tray = {
                        drawer = true;
                      };
                    };
                  };
                };

                "noctalia/palettes/stylix.json" = {
                  generator = (pkgs.formats.json {}).generate "stylix.toml";
                  value = let
                    c = osConfig.lib.stylix.colors.withHashtag;
                  in {
                    dark = {
                      mPrimary = c.base0D;
                      mOnPrimary = c.base00;
                      mSecondary = c.base0E;
                      mOnSecondary = c.base00;
                      mTertiary = c.base0C;
                      mOnTertiary = c.base00;
                      mError = c.base0F;
                      mOnError = c.base00;
                      mSurface = c.base00;
                      mOnSurface = c.base05;
                      mSurfaceVariant = c.base01;
                      mOnSurfaceVariant = c.base04;
                      mOutline = c.base03;
                      mHover = c.base02;
                      mOnHover = c.base05;
                      terminal = {
                        background = c.base00;
                        foreground = c.base05;
                        cursor = c.base05;
                        cursorText = c.base00;
                        selectionBg = c.base02;
                        selectionFg = c.base05;
                        normal = {
                          black = c.base01;
                          red = c.base0F;
                          green = c.base0B;
                          yellow = c.base0A;
                          blue = c.base0D;
                          magenta = c.base0E;
                          cyan = c.base0C;
                          white = c.base05;
                        };

                        bright = {
                          black = c.base03;
                          red = c.base0F;
                          green = c.base0B;
                          yellow = c.base0A;
                          blue = c.base0D;
                          magenta = c.base0E;
                          cyan = c.base0C;
                          white = c.base07;
                        };
                      };
                    };
                  };
                };
              };
            };
          };

          systemd = {
            services = {
              "noctalia" = {
                description = "Noctalia Desktop Shell";
                partOf = [
                  "graphical-session.target"
                ];
                after = [
                  "graphical-session.target"
                ];
                wantedBy = [
                  "graphical-session.target"
                ];

                serviceConfig = {
                  ExecStart = lib.getExe inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default;
                  Restart = "on-failure";
                  RestartSec = 1;
                  RestartSteps = 3;
                  RestartMaxDelaySec = 6;
                  Slice = "session.slice";

                  NoNewPrivileges = true;
                  ProtectSystem = "strict";
                  ProtectControlGroups = true;
                  ProtectKernelTunables = true;
                  ProtectKernelModules = true;
                  ProtectKernelLogs = true;
                  ProtectClock = true;
                  ProtectHostname = true;
                  LockPersonality = true;
                  RestrictRealtime = true;
                  RestrictSUIDSGID = true;
                  RestrictNamespaces = true;
                  RemoveIPC = true;
                  KeyringMode = "private";
                  SystemCallArchitectures = "native";
                  SystemCallFilter = [
                    "@system-service"
                    "~@privileged"
                    "~@mount"
                    "~@swap"
                    "~@reboot"
                    "~@obsolete"
                  ];

                  RestrictAddressFamilies = [
                    "AF_UNIX"
                    "AF_INET"
                    "AF_INET6"
                    "AF_NETLINK"
                  ];

                  PrivateTmp = true;
                  DevicePolicy = "closed";
                  DeviceAllow = [
                    "char-drm rw"
                  ];

                  TemporaryFileSystem = "%h:ro";
                  BindReadOnlyPaths = [
                    "-%h/.config/noctalia"
                    "-%h/.config/matugen"
                    "-%h/.config/gtk-3.0"
                    "-%h/.config/gtk-4.0"
                    "-%h/.config/qt5ct"
                    "-%h/.config/qt6ct"
                    "-%h/.config/fontconfig"
                    "-%h/.icons"
                    "-%h/.local/share/icons"
                    "-%h/.local/share/themes"
                    "-%h/.local/share/fonts"
                    "-%h/.local/share/applications"
                    "-%h/Pictures/pfp4_mini.jpg"
                    "-%h/Pictures/logo.svg"
                  ];

                  BindPaths = [
                    "-%h/.local/state/noctalia"
                    "-%h/.cache/noctalia"
                    "-%h/.cache/fontconfig"
                    "-%h/.cache/mesa_shader_cache"
                    "-%h/.cache/mesa_shader_cache_db"
                    "-%h/Pictures/Screenshots"
                  ];
                };
              };

              "noctalia-dnd-off" = {
                description = "Disable Noctalia Do Not Disturb";
                serviceConfig = {
                  Type = "oneshot";
                  ExecStart = "${inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default} msg notification-dnd-set false";
                  NoNewPrivileges = true;
                  PrivateTmp = true;
                  PrivateDevices = true;
                  PrivateNetwork = true;
                  ProtectSystem = "strict";
                  TemporaryFileSystem = "%h:ro";
                };
              };

              "noctalia-dnd-on" = {
                description = "Enable Noctalia Do Not Disturb";
                serviceConfig = {
                  Type = "oneshot";
                  ExecStart = "${inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default} msg notification-dnd-set true";
                  NoNewPrivileges = true;
                  PrivateTmp = true;
                  PrivateDevices = true;
                  PrivateNetwork = true;
                  ProtectSystem = "strict";
                  TemporaryFileSystem = "%h:ro";
                };
              };
            };

            timers = {
              "noctalia-dnd-off" = {
                wantedBy = [
                  "timers.target"
                ];

                timerConfig = {
                  OnCalendar = "*-*-* 08:00:00";
                  Persistent = true;
                };
              };

              "noctalia-dnd-on" = {
                wantedBy = [
                  "timers.target"
                ];

                timerConfig = {
                  OnCalendar = "*-*-* 22:00:00";
                  Persistent = true;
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
      "noctalia" = {
        type = "github";
        owner = "noctalia-dev";
        repo = "noctalia";
      };
    };
  };
}
