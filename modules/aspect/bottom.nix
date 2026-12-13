{den, ...}: {
  den = {
    aspects = {
      "bottom" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            bottom
          ];
        };
      };
    };
  };
}
