{den, ...}: {
  den = {
    aspects = {
      "zram" = {
        nixos = {
          services = {
            zram-generator = {
              enable = true;
              settings = {
                "zram0" = {
                  zram-size = "ram";
                  compression-algorithm = "zstd(level=1) zstd(level=3) (type=idle)";
                  swap-priority = "32767";
                };
              };
            };
          };
        };
      };
    };
  };
}
