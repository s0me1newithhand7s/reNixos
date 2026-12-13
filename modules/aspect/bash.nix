{den, ...}: {
  den = {
    aspects = {
      "bash" = {
        nixos = {
          programs = {
            bash = {
              enable = false;
            };
          };
        };
      };
    };
  };
}
