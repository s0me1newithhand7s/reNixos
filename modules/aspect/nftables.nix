{den, ...}: {
  den = {
    aspects = {
      "nftables" = {
        nixos = {
          networking = {
            firewall = {
              enable = false;
            };

            nftables = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
