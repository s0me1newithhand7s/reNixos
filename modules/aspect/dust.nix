{den, ...}: {
  den = {
    aspects = {
      "dust" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            dust
          ];
        };
      };
    };
  };
}
