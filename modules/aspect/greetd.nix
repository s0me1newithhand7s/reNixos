_: {
  den = {
    aspects = {
      "greeter" = {
        nixos = {config, ...}: {
          services = {
            displayManager = {
              noctalia-greeter = {
                enable = true;

                cursorTheme = {
                  package = config.stylix.cursor.package;
                  name = config.stylix.cursor.name;
                };

                settings = {
                  appearance = {
                    scheme = "Noctalia";
                    theme_mode = "dark";
                    wallpaper = {
                      path = "${config.stylix.image}";
                      fill_mode = "crop";
                    };
                  };

                  session = {
                    default = "Umbriel (uwsm-managed)";
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
