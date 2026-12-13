{den, ...}: {
  den = {
    aspects = {
      "nano" = {
        nixos = {
          programs = {
            nano = {
              enable = false;
            };
          };
        };
      };
    };
  };
}
