{den, ...}: {
  den = {
    aspects = {
      "bat" = {
        hjem = {pkgs, ...}: {
          programs = with pkgs; [
            bat
          ];
        };
      };
    };
  };
}
