{den, ...}: {
  den = {
    aspects = {
      "scx" = {
        nixos = {pkgs, ...}: {
          services = {
            scx-loader = {
              enable = true;
              schedsPackages = with pkgs.scx; [
                full
              ];
            };
          };
        };
      };
    };
  };
}
