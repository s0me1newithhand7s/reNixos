{den, ...}: {
  den = {
    aspects = {
      "librewolf" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            librewolf
          ];
        };
      };
    };
  };
}
