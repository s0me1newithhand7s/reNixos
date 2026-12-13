{den, ...}: {
  den = {
    aspects = {
      "atuin" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            atuin
          ];

          xdg = {
            config = {
              files = {
                "atuin/config.toml" = {
                  generator = (pkgs.formats.toml {}).generate "baz";
                  value = {
                    keymap_mode = "vim-normal";
                    cursor_style = "blink-block";
                    bind_up_arrow = false;
                    daemon = {
                      enabled = true;
                      systemd_socket = true;
                    };
                  };
                };

                "nushell/autoload/atuin.nu" = {
                  source = pkgs.runCommand "atuin-nu-init" {} ''
                    ${lib.getExe pkgs.atuin} init nu > $out
                  '';
                };
              };
            };
          };

          systemd = {
            services = {
              "atuin-daemon" = {
                description = "Atuin daemon";
                wantedBy = [
                  "default.target"
                ];

                serviceConfig = {
                  ExecStart = "${lib.getExe pkgs.atuin} daemon start";
                  Restart = "on-failure";
                  RestartSteps = 3;
                  RestartMaxDelaySec = 6;

                  NoNewPrivileges = true;
                  PrivateTmp = true;
                  PrivateDevices = true;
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

                  PrivateNetwork = true;
                  RestrictAddressFamilies = [
                    "AF_UNIX"
                  ];

                  TemporaryFileSystem = "%h:ro";
                  BindReadOnlyPaths = [
                    "-%h/.config/atuin"
                  ];

                  BindPaths = [
                    "-%h/.local/share/atuin"
                  ];
                };
              };
            };

            sockets = {
              "atuin-daemon" = {
                wantedBy = [
                  "sockets.target"
                ];

                socketConfig = {
                  ListenStream = "%t/atuin.sock";
                  SocketMode = "0600";
                  RemoveOnStop = true;
                };
              };
            };
          };
        };
      };
    };
  };
}
