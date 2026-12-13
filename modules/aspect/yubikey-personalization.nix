{den, ...}: {
  den = {
    aspects = {
      "yubikey-personalization" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            yubikey-personalization
          ];
        };
      };
    };
  };
}
