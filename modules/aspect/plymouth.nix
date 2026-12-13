{den, ...}: {
  den = {
    aspects = {
      "plymouth" = {
        nixos = {pkgs, ...}: {
          boot = {
            plymouth = {
              enable = true;
              themePackages = with pkgs; [
                plymouth-blahaj-theme
              ];
            };
          };
        };
      };
    };
  };
}
