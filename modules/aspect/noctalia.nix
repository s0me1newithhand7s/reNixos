{inputs, ...}: {
  den = {
    aspects = {
      "noctalia" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = [
            inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default
          ];

          file = {
            xdg_config = {
              "noctalia/config.toml" = {
                source = (pkgs.formats.toml {}).generate "config.toml" {
                  audio = {
                    spectrum_frame_rate = 120;
                  };

                  bar = {
                    default = {
                      capsule = true;
                      end = [
                        "network "
                        "keyboard_layout "
                        "spacer_2 "
                        "privacy "
                        "battery "
                        "input_volume "
                        "output_volume "
                        "spacer_2 "
                        "tray "
                        "notifications "
                      ];

                      margin_ends = 0;
                      panel_overlap = 0;
                      position = "right ";
                      start = [
                        "control-center "
                        "workspaces "
                        "media "
                      ];
                      thickness = 33;
                    };
                  };

                  brightness = {
                    sync_all_monitors = true;
                  };

                  calendar = {
                    enabled = true;
                  };

                  control_center = {
                    sidebar = "full";
                    sidebar_section = "full";
                    calendar = {
                      show_week_numbers = true;
                    };
                  };

                  desktop_widgets = {
                    schema_version = 2;
                    widget_order = [
                      "desktop-widget-0000000000000001"
                      "desktop-widget-0000000000000002"
                      "desktop-widget-0000000000000003"
                      "desktop-widget-0000000000000004"
                      "desktop-widget-0000000000000005"
                      "desktop-widget-0000000000000006"
                      "desktop-widget-0000000000000007"
                    ];

                    grid = {
                      cell_size = 16;
                      major_interval = 4;
                      visible = true;
                    };

                    widget = {
                      "desktop-widget-0000000000000001" = {
                        box_height = 128.0;
                        box_width = 896.0;
                        cx = 640.0;
                        cy = 240.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "clock";
                        settings = {
                          background = false;
                          background_color = "surface";
                          background_opacity = 0.01;
                          background_padding = 0;
                          background_radius = 12;
                          center_text = true;
                          circle = true;
                          clock_style = "digital";
                          color = "on_surface";
                          font_family = "";
                          format = "%H:%M:%S";
                          shadow = false;
                          show_seconds = true;
                          timezone = "";
                        };
                      };

                      "desktop-widget-0000000000000002" = {
                        box_height = 64.0;
                        box_width = 144.0;
                        cx = 888.0;
                        cy = 368.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "weather";
                        settings = {
                          background = false;
                          background_opacity = 0.01;
                          background_padding = 10;
                          shadow = false;
                        };
                      };

                      "desktop-widget-0000000000000003" = {
                        box_height = 64.0;
                        box_width = 1200.0;
                        cx = 624.0;
                        cy = 752.0000610351562;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "audio_visualizer";
                        settings = {
                          background_opacity = 1.0;
                          background_padding = 0;
                          bands = 64;
                          color_2 = "on_primary_container";
                          reversed = true;
                          show_wave = false;
                          show_when_idle = true;
                        };
                      };

                      "desktop-widget-0000000000000004" = {
                        box_height = 224.0;
                        box_width = 128.0;
                        cx = 1088.0;
                        cy = 576.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "media_player";
                        settings = {
                          album_art_background = true;
                          audio_visualizer = false;
                          background_opacity = 1.0;
                          background_padding = 10;
                          hide_when_no_media = false;
                          layout = "horizontal";
                        };
                      };

                      "desktop-widget-0000000000000005" = {
                        box_height = 64.0;
                        box_width = 640.0;
                        cx = 640.0;
                        cy = 112.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "clock";
                        settings = {
                          background = false;
                          format = "%A, %B %-d";
                          shadow = false;
                        };
                      };

                      "desktop-widget-0000000000000006" = {
                        box_height = 128.0;
                        box_width = 256.0;
                        cx = 160.0;
                        cy = 640.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "sysmon";
                        settings = {
                          background_opacity = 1.0;
                          background_padding = 0;
                          stat = "cpu_usage";
                          stat2 = "cpu_temp";
                        };
                      };

                      "desktop-widget-0000000000000007" = {
                        box_height = 128.0;
                        box_width = 256.0;
                        cx = 160.0;
                        cy = 496.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "sysmon";
                        settings = {
                          background_opacity = 1.0;
                          background_padding = 0;
                          stat = "gpu_usage";
                          stat2 = "gpu_temp";
                        };
                      };
                    };
                  };

                  dock = {
                    active_monitor_only = true;
                    cross_axis_padding = 0;
                    enabled = true;
                    icon_size = 36;
                    item_spacing = 16;
                    launcher_position = "end";
                    magnification_scale = 2.0;
                    main_axis_padding = 24;
                    reserve_space = false;
                    show_dots = true;
                    smart_auto_hide = true;
                  };

                  location = {
                    address = "Kazan, Russia";
                  };

                  lockscreen = {
                    dnd = true;
                    transition = ["fade"];
                  };

                  lockscreen_widgets = {
                    enabled = true;
                    schema_version = 2;
                    widget_order = [
                      "lockscreen-login-box"
                      "lockscreen-widget-0000000000000001"
                      "lockscreen-widget-0000000000000003"
                      "lockscreen-widget-0000000000000004"
                    ];

                    grid = {
                      cell_size = 16;
                      major_interval = 4;
                      visible = true;
                    };

                    widget = {
                      "lockscreen-login-box" = {
                        box_height = 70.0;
                        box_width = 272.0;
                        cx = 640.0;
                        cy = 752.0000610351562;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "login_box";
                        settings = {
                          background_color = "surface_container";
                          background_opacity = 0.0;
                          background_radius = 12.0;
                          center_password_text = true;
                          input_opacity = 1.0;
                          input_radius = 6.0;
                          layout = "compact";
                          show_caps_lock = true;
                          show_keyboard_layout = true;
                          show_login_button = true;
                          show_media = false;
                          show_media_controls = true;
                          show_password_reveal = false;
                          show_session_buttons = true;
                          show_unlock_hint = false;
                          show_weather = false;
                        };
                      };

                      "lockscreen-widget-0000000000000001" = {
                        box_height = 128.0;
                        box_width = 384.0;
                        cx = 640.0;
                        cy = 176.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "clock";
                        settings = {
                          background_opacity = 0.0;
                          background_padding = 0;
                          center_text = true;
                          clock_style = "digital";
                          format = "%H:%M";
                        };
                      };

                      "lockscreen-widget-0000000000000003" = {
                        box_height = 96.0;
                        box_width = 96.0;
                        cx = 640.0;
                        cy = 656.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "sticker";
                        settings = {
                          background_opacity = 0.0;
                          image_path = "/home/hand7s/Projects/flake/dist/pfp.jpg";
                          opacity = 1.0;
                        };
                      };

                      "lockscreen-widget-0000000000000004" = {
                        box_height = 64.0;
                        box_width = 384.0;
                        cx = 640.0;
                        cy = 64.0;
                        output = "*";
                        placement_height = 800.0;
                        placement_width = 1280.0;
                        rotation = 0.0;
                        type = "clock";
                        settings = {
                          background_opacity = 0.0;
                          format = "%A, %B %-d";
                        };
                      };
                    };
                  };

                  nightlight = {
                    enabled = true;
                    temperature_day = 10000;
                    temperature_night = 4500;
                  };

                  notification = {
                    border = false;
                    newest_on_edge = true;
                  };

                  osd = {
                    border = false;
                    orientation = "vertical";
                    position_vertical = "center_left";
                  };

                  shell = {
                    circular_avatar = false;
                    launch_apps_as_systemd_services = true;
                    polkit_agent = true;
                    screen_time_enabled = true;
                    umbriel_audio_provider_enabled = true;

                    greeter_sync = {
                      auto_sync = true;
                    };

                    launcher = {
                      app_grid = true;
                      category_icons_only = true;
                      layout = "simple";
                      show_app_actions = true;
                    };

                    panel = {
                      borders = false;
                      clipboard_placement = "attached";
                      clipboard_position = "auto";
                      launcher_placement = "attached";
                      launcher_position = "auto";
                      open_near_click_clipboard = true;
                      open_near_click_control_center = true;
                      open_near_click_launcher = true;
                      open_near_click_session = true;
                      open_near_click_wallpaper = true;
                      polkit_placement = "attached";
                      polkit_position = "auto";
                    };

                    screen_corners = {
                      enabled = true;
                    };

                    screenshot = {
                      annotate = true;
                      directory = "/home/hand7s/Pictures";
                    };

                    session = {
                      grid = true;
                      grid_columns = 2;
                      actions = [
                        {
                          action = "logout";
                          countdown_seconds = 0.0;
                          enabled = true;
                          shortcut = "2";
                          variant = "default";
                        }

                        {
                          action = "lock_and_suspend";
                          countdown_seconds = 0.0;
                          enabled = true;
                          shortcut = "3";
                          variant = "default";
                        }

                        {
                          action = "reboot";
                          countdown_seconds = 0.0;
                          enabled = true;
                          shortcut = "4";
                          variant = "default";
                        }

                        {
                          action = "shutdown";
                          countdown_seconds = 0.0;
                          enabled = true;
                          shortcut = "5";
                          variant = "destructive";
                        }
                      ];
                    };

                    shadow = {
                      direction = "center";
                    };
                  };

                  theme = {
                    builtin = "Rosé Pine";
                    community_palette = "Tokyo Night Moon";
                    source = "community";
                    wallpaper_scheme = "m3-content";

                    templates = {
                      builtin_ids = [
                        "btop"
                        "gtk4"
                        "ghostty"
                        "umbriel"
                      ];

                      community_ids = [
                        "ungoogled-chromium"
                        "discord"
                        "telegram"
                        "fastfetch"
                        "obs"
                        "cachyos-pi"
                        "yazi"
                        "zellij"
                      ];
                    };
                  };

                  weather = {
                    refresh_minutes = 25;
                  };

                  widget = {
                    battery = {
                      hide_when_full = true;
                      hide_when_plugged = true;
                      peek = true;
                    };

                    clock = {
                      anchor = true;
                      format = "⏱️:%H:%M:%S";
                    };

                    control-center = {
                      glyph = "brand-snowflake";
                      scale = 1.5;
                    };

                    input_volume = {
                      peek = true;
                    };

                    keyboard_layout = {
                      display = "full";
                      peek = true;
                    };

                    media = {
                      min_length = 79;
                      title_scroll = "on_hover";
                    };

                    network = {
                      peek = true;
                      vpn_status = "both";
                    };

                    output_volume = {
                      peek = true;
                    };

                    spacer_2 = {
                      type = "spacer";
                    };

                    tray = {
                      drawer = true;
                      hide_passive = false;
                    };

                    volume = {
                      peek = true;
                    };

                    workspaces = {
                      hide_when_empty = true;
                      show_tooltip = true;
                      style = "minimal";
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

                path = [
                  inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default
                ];

                script = ''
                  exec ${lib.getExe inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default}
                '';

                serviceConfig = {
                  Restart = "on-failure";
                  RestartSec = 1;
                  RestartSteps = 3;
                  RestartMaxDelaySec = 6;
                  Slice = "session.slice";
                };
              };

              "noctalia-dnd-off" = {
                description = "Disable Noctalia Do Not Disturb";
                path = [
                  inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default
                ];

                script = ''
                  exec ${lib.getExe inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default} msg notification-dnd-set false
                '';
                serviceConfig = {
                  Type = "oneshot";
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
                path = [
                  inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default
                ];
                script = ''
                  exec ${lib.getExe inputs."noctalia".packages.${pkgs.stdenv.hostPlatform.system}.default} msg notification-dnd-set true
                '';
                serviceConfig = {
                  Type = "oneshot";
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
