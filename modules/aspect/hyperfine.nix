{den, ...}: {
  den = {
    aspects = {
      "hyperfine" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            hyperfine
          ];
        };
      };
    };
  };
}
