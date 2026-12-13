{den, ...}: {
  den = {
    aspects = {
      "tokei" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            tokei
          ];
        };
      };
    };
  };
}
