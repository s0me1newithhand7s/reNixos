{den, ...}: {
  den = {
    aspects = {
      "steam-rom-manager" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            steam-rom-manager
          ];
        };
      };
    };
  };
}
