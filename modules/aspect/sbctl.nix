{den, ...}: {
  den = {
    aspects = {
      "sbctl" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            sbctl
          ];
        };
      };
    };
  };
}
