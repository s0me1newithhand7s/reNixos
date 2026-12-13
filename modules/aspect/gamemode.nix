{den, ...}: {
  den = {
    aspects = {
      "gamemode" = {
        nixos = {
          programs = {
            gamemode = {
              enable = true;
              enableRenice = true;
            };
          };
        };
      };
    };
  };
}
