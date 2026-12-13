{den, ...}: {
  den = {
    aspects = {
      "proton-pass" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            proton-pass
          ];
        };
      };
    };
  };
}
