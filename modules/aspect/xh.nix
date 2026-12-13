{den, ...}: {
  den = {
    aspects = {
      "xh" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            xh
          ];
        };
      };
    };
  };
}
