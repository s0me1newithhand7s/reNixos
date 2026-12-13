{den, ...}: {
  den = {
    aspects = {
      "gamescope" = {
        nixos = {pkgs, ...}: {
          programs = {
            gamescope = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
