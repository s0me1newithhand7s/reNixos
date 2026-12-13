{den, ...}: {
  den = {
    aspects = {
      "gtk" = {
        hjem = {pkgs, ...}: {
          rum = {
            misc = {
              gtk = {
                packages = with pkgs; [
                  morewaita-icon-theme
                ];

                settings = {
                  application-prefer-dark-theme = true;
                  gtk-icon-theme-name = "MoreWaita";
                };
              };
            };
          };
        };
      };
    };
  };
}
