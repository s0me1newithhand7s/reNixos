{den, ...}: {
  den = {
    aspects = {
      "sd" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            sd
          ];
        };
      };
    };
  };
}
