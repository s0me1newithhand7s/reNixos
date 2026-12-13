{den, ...}: {
  den = {
    aspects = {
      "discord-ptb" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            (
              discord-ptb.override {
                withVencord = true;
              }
            )
          ];
        };
      };
    };
  };
}
