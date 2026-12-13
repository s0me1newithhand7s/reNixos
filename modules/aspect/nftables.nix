{den, ...}: {
  den = {
    aspects = {
      "nftables" = {
        nixos = {
          networkings = {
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
