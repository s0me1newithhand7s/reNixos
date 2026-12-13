{den, ...}: {
  den = {
    aspects = {
      "monero-cli" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            monero-cli
          ];
        };
      };
    };
  };
}
