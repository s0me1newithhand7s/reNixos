{den, ...}: {
  den = {
    aspects = {
      "dconf" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            dconf
          ];
        };
      };
    };
  };
}
