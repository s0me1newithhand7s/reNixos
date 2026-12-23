{den, ...}: {
  den = {
    aspects = {
      "tools" = {
        nixos = {
          lib,
          options,
          ...
        }: {
          system = {
            tools =
              lib.mapAttrs
              (
                _: _: {
                  enable = false;
                }
              )
              options.system.tools;
          };
        };
      };
    };
  };
}
