{den, ...}: {
  den = {
    aspects = {
      "nixos-anywhere" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            nixos-anywhere
          ];
        };
      };
    };
  };
}
