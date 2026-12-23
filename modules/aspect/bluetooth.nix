{den, ...}: {
  den = {
    aspects = {
      "bluetooth" = {
        nixos = {pkgs, ...}: {
          hardware = {
            bluetooth = {
              enable = true;
              powerOnBoot = true;

              settings = {
                General = {
                  Experimental = true;
                };
              };
            };
          };

          environment = {
            systemPackages = [
              pkgs.bluetui
            ];
          };
        };
      };
    };
  };
}
