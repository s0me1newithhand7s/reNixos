{den, ...}: {
  den = {
    aspects = {
      "tealdeer" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            tealdeer
          ];

          xdg = {
            config = {
              files = {
                "tealdeer/config.toml" = {
                  generator = (pkgs.formats.toml {}).generate "tealdeer-config.toml";
                  value = {
                    updates = {
                      auto_update = true;
                      auto_update_interval_hours = 24;
                      download_languages = [
                        "en"
                      ];
                    };

                    search = {
                      languages = [
                        "en"
                      ];

                      platforms = [
                        "current"
                        "common"
                        "linux"
                        "all"
                      ];
                    };

                    display = {
                      compact = false;
                      show_title = true;
                      use_pager = true;
                    };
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
