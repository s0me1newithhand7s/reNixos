{den, ...}: {
  den = {
    aspects = {
      "oo7" = {
        nixos = {pkgs, ...}: {
          services = {
            oo7 = {
              enable = true;
            };
          };

          environment = {
            systemPackages = [
              pkgs.oo7-cli
            ];
          };
        };
      };
    };
  };
}
