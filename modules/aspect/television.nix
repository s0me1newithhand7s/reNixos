{den, ...}: {
  den = {
    aspects = {
      "television" = {
        hjem = {pkgs, ...}: {
          programs = with pkgs; [
            television
          ];
        };
      };
    };
  };
}
