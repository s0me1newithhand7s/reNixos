{den, ...}: {
  den = {
    aspects = {
      "iwd" = {
        nixos = {pkgs, ...}: {
          networking = {
            useDHCP = false;

            wireless = {
              iwd = {
                enable = true;

                settings = {
                  General = {
                    EnableNetworkConfiguration = true;
                  };

                  Network = {
                    EnableIPv6 = true;
                    NameResolvingService = "systemd";
                  };

                  Settings = {
                    AutoConnect = true;
                  };
                };
              };
            };
          };

          environment = {
            systemPackages = [
              pkgs.impala
            ];
          };
        };
      };
    };
  };
}
