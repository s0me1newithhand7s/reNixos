{den, ...}: {
  den = {
    aspects = {
      "tuned" = {
        nixos = {
          powerManagement = {
            enable = true;
          };

          services = {
            tuned = {
              enable = true;
              ppdSupport = true;
            };
          };
        };
      };
    };
  };
}
