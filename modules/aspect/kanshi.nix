{den, ...}: {
  den = {
    aspects = {
      "kanshi" = {
        maid = {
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
                text = ''
                  profile default {
                    output "Shenzhen KTC Technology Group AQ27H3 0x00000001" mode 2560x1440@164.998Hz position 1080,240 adaptive_sync on
                    output "Shenzhen KTC Technology Group AF24H1             0000000000000" mode 1920x1080@179.999Hz transform 270 position 0,0 adaptive_sync on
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

                path = [
                  pkgs.kanshi
                ];

                script = ''
                  exec ${lib.getExe pkgs.kanshi}
                '';

                serviceConfig = {
                  Restart = "always";
                  RestartSec = 2;

                  NoNewPrivileges = true;
                  PrivateTmp = true;
                  PrivateDevices = true;
                  PrivateNetwork = true;
                  ProtectSystem = "strict";
                  ProtectControlGroups = true;
                  ProtectKernelTunables = true;
                  ProtectKernelModules = true;
                  ProtectKernelLogs = true;
                  ProtectClock = true;
                  ProtectHostname = true;
                  LockPersonality = true;
                  MemoryDenyWriteExecute = true;
                  RestrictRealtime = true;
                  RestrictSUIDSGID = true;
                  RestrictNamespaces = true;
                  RemoveIPC = true;
                  KeyringMode = "private";
                  SystemCallArchitectures = "native";
                  SystemCallFilter = [
                    "@system-service"
                    "~@privileged"
                  ];

                  RestrictAddressFamilies = [
                    "AF_UNIX"
                  ];

                  TemporaryFileSystem = "%h:ro";

                  BindReadOnlyPaths = [
                    "-%h/.config/kanshi"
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
