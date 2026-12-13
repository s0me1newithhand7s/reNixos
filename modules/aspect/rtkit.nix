{den, ...}: {
  den = {
    aspects = {
      "rtkit" = {
        nixos = {
          security = {
            rtkit = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
