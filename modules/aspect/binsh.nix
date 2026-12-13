{den, ...}: {
  den = {
    aspects = {
      "binsh" = {
        nixos = {pkgs, ...}: {
          environment = {
            binsh = lib.mkForce "${lib.getExe pkgs.dash}";
          };
        };
      };
    };
  };
}
