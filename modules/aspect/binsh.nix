{den, ...}: {
  den = {
    aspects = {
      "binsh" = {
        nixos = {pkgs, ...}: {
          environment = {
            binsh = pkgs.dash;
          };
        };
      };
    };
  };
}
