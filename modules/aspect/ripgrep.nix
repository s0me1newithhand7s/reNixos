{den, ...}: {
  den = {
    aspects = {
      "ripgrep" = {
        hjem = {pkgs, ...}: {
          programs = with pkgs; [
            ripgrep
          ];
        };
      };
    };
  };
}
