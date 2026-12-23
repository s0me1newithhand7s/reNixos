{den, ...}: {
  den = {
    hosts = {
      "hazel" = {
        system = "x86_64-linux";
      };
    };

    aspects = {
      "hazel" = {
        nixos = {
          boot = {
            loader = {
              systemd-boot = {
                enable = true;
              };
            };
          };
        };
      };
    };
  };
}
