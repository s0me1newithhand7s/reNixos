{den, ...}: {
  den = {
    aspects = {
      "tealdeer" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            tealdeer
          ];

          file = {
            xdg_config = {
              "tealdeer/config.toml" = {
                source = (pkgs.formats.toml {}).generate "tealdeer-config.toml" {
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
}
