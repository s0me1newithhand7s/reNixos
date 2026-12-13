{den, ...}: {
  den = {
    aspects = {
      "bubblewrap" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            bubblewrap
          ];
        };
      };
    };
  };
}
