{den, ...}: {
  den = {
    aspects = {
      "anki-bin" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            anki-bin
          ];
        };
      };
    };
  };
}
