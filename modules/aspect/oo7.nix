{den, ...}: {
  den = {
    aspects = {
      "oo7" = {
        nixos = {...}: {
          services = {
            oo7 = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
