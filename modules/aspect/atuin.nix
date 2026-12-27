_: {
  den = {
    aspects = {
      "atuin" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            atuin
          ];

          file = {
            xdg_config = {
              "atuin/config.toml" = {
                source = (pkgs.formats.toml {}).generate "atuin-config" {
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
                  export HOME=$(mktemp -d)
                  export ATUIN_CONFIG_DIR="$HOME/.config/atuin"
                  ${lib.getExe pkgs.atuin} init nu > $out
                '';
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

                path = [
                  pkgs.atuin
                ];

                script = ''
                  exec ${lib.getExe pkgs.atuin} daemon start
                '';

                serviceConfig = {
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
