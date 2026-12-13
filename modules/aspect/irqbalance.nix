{den, ...}: {
  den = {
    aspects = {
      "irqbalance" = {
        nixos = {
          services = {
            irqbalance = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
