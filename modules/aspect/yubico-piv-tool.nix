{den, ...}: {
  den = {
    aspects = {
      "yubico-piv-tool" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            yubico-piv-tool
          ];
        };
      };
    };
  };
}
