{den, ...}: {
  den = {
    aspects = {
      "oomd" = {
        nixos = {
          systemd = {
            oomd = {
              enableRootSlice = true;
              enableUserSlices = true;
              enableSystemSlice = true;
            };
          };
        };
      };
    };
  };
}
