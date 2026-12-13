{den, ...}: {
  den = {
    aspects = {
      "rsync" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            rsync
          ];
        };
      };
    };
  };
}
