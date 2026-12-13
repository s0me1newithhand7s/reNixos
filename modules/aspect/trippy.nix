{den, ...}: {
  den = {
    aspects = {
      "trippy" = {
        hjem = {pkgs, ...}: {
          programs = with pkgs; [
            trippy
          ];
        };
      };
    };
  };
}
