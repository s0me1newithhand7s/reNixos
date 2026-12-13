{den, ...}: {
  den = {
    aspects = {
      "heroic" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            heroic
          ];
        };
      };
    };
  };
}
