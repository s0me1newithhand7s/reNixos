{den, ...}: {
  den = {
    aspects = {
      "parsec-bin" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            parsec-bin
          ];
        };
      };
    };
  };
}
