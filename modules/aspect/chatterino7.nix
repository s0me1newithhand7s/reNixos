{den, ...}: {
  den = {
    aspects = {
      "chatterino7" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            chatterino7
          ];
        };
      };
    };
  };
}
