{den, ...}: {
  den = {
    aspects = {
      "nh" = {
        nixos = {
          programs = {
            nh = {
              enable = true;
              flake = "git+file///home/hand7s/Projects/flake";
              clean = {
                enable = true;
                dates = "weekly";
                extraArgs = "--keep 2 --keep-since 2d";
              };
            };
          };
        };
      };
    };
  };
}
