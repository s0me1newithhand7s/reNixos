{den, ...}: {
  den = {
    aspects = {
      "dua" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            dua
          ];
        };
      };
    };
  };
}
