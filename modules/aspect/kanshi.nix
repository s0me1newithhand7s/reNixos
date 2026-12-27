_: {
  den = {
    aspects = {
      "kanshi" = {
        maid = {
          host,
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            kanshi
          ];

          file = {
            xdg_config = {
              "kanshi/config" = {
                text =
                  {
                    ada = ''
                      profile default {
                        output "DP-1" {
                          enable
                          mode 2560x1440@180Hz
                          position 0,0
                        }
                        output "DP-2" {
                          enable
                          mode 2560x1440@180Hz
                          position 2560,0
                        }
                      }
                    '';

                    fern = ''
                      profile default {
                        output "eDP-1" {
                          enable
                          mode 1600x2560@144.000Hz
                          scale 2.0
                          transform 90
                        }
                      }
                    '';
                  }.${
                    host.name
                  }
                    or ''
                    profile default {
                      output "*" {
                        enable
                        mode preferred
                        scale 1
                      }
                    }
                  '';
              };
            };
          };

          systemd = {
            services = {
              "kanshi" = {
                description = "Dynamic output configuration";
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
                  Type = "simple";
                  Slice = "session.slice";
                  ExecStart = "${lib.getExe pkgs.kanshi}";
                  Restart = "on-failure";
                  RestartSec = 2;

                  NoNewPrivileges = true;
                  LockPersonality = true;
                  MemoryDenyWriteExecute = true;
                  RestrictRealtime = true;
                  RestrictSUIDSGID = true;
                  RestrictNamespaces = true;
                  KeyringMode = "private";
                  SystemCallArchitectures = "native";
                  SystemCallFilter = [
                    "@system-service"
                    "~@privileged"
                  ];

                  RestrictAddressFamilies = [
                    "AF_UNIX"
                  ];
                };
              };
            };
          };
        };
      };
    };
  };
}
