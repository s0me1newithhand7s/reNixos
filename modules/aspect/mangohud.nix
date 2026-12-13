{den, ...}: {
  den = {
    aspects = {
      "mangohud" = {
        hjem = {pkgs, ...}: {
          programs = with pkgs; [
            mangohud
          ];
        };
      };
    };
  };
}
