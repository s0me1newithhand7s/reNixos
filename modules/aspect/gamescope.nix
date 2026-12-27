_: {
  den = {
    aspects = {
      "gamescope" = {
        nixos = _: {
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
