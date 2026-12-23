{den, ...}: {
  den = {
    aspects = {
      "documentation" = {
        nixos = {lib, ...}: {
          documentation =
            {
              enable = false;
            }
            // lib.genAttrs [
              "dev"
              "doc"
              "info"
              "man"
              "nixos"
            ] (
              _: {
                enable = false;
              }
            );
        };
      };
    };
  };
}
