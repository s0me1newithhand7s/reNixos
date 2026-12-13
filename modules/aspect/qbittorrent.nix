{den, ...}: {
  den = {
    aspects = {
      "qbittorrent" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            qbittorrent-enhanced
          ];
        };
      };
    };
  };
}
