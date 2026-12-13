{den, ...}: {
  den = {
    aspects = {
      "yubikey-touch-detector" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            yubikey-touch-detector
          ];
        };
      };
    };
  };
}
