{den, ...}: {
  den = {
    aspects = {
      "uwsm" = {
        nixos = {
          pkgs,
          lib,
          ...
        }: {
          programs = {
            uwsm = {
              enable = true;
              waylandCompositors = {
                "gamescope" = {
                  prettyName = "Gamsescope";
                  comment = "Gamescope managed by UWSM";
                  binPath = "${lib.getExe pkgs.gamescope}";
                  extraArgs = [
                    "-e"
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
