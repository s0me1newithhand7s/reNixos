_: {
  den = {
    aspects = {
      "lisgd" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            lisgd
          ];

          systemd = {
            services = {
              "lisgd" = {
                description = "Libinput Synthetic Gesture Daemon (Touchscreen)";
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
                  pkgs.lisgd
                ];

                script = ''
                  exec ${lib.getExe pkgs.lisgd} \
                    -d /dev/input/touchscreen \
                    -o 1 \
                    -g "4,DU,*,R,umbriel msg overview-toggle" \
                    -g "4,UD,*,R,umbriel msg overview-spread-toggle" \
                    -g "4,LR,*,R,noctalia msg panel-toggle launcher" \
                    -g "4,RL,*,R,noctalia msg panel-toggle control-center" \
                    -g "3,DU,*,R,umbriel msg workspace-next" \
                    -g "3,UD,*,R,umbriel msg workspace-previous"
                '';

                serviceConfig = {
                  Type = "simple";
                  Slice = "session.slice";
                  Restart = "on-failure";
                  RestartSec = 2;

                  NoNewPrivileges = true;
                  PrivateTmp = true;
                  LockPersonality = true;
                  MemoryDenyWriteExecute = true;
                };
              };
            };
          };
        };
      };
    };
  };
}
