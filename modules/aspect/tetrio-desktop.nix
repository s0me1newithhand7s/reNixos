{den, ...}: {
  den = {
    aspects = {
      "tetrio-desktop" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            tetrio-desktop
          ];
        };
      };
    };
  };
}
