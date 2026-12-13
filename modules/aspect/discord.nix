{den, ...}: {
  den = {
    aspects = {
      "discord" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            (
              discord.override {
                withVencord = true;
              }
            )
          ];
        };
      };
    };
  };
}
