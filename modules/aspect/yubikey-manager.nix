{den, ...}: {
  den = {
    aspects = {
      "yubikey-manager" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            yubikey-manager
          ];
        };
      };
    };
  };
}
