{den, ...}: {
  den = {
    aspects = {
      "thunderbird" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            thunderbird
          ];
        };
      };
    };
  };
}
