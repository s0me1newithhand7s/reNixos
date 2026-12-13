{den, ...}: {
  den = {
    aspects = {
      "monero-gui" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            monero-gui
          ];
        };
      };
    };
  };
}
