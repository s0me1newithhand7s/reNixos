{den, ...}: {
  den = {
    aspects = {
      "iamb" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            iamb
          ];

          xdg = {
            config = {
              files = {
                "iamb/config.toml" = {
                  generator = (pkgs.formats.toml {}).generate "iamb-config.toml";
                  value = {
                    default_profile = "hand7s";
                    profiles = {
                      hand7s = {
                        user_id = "@s0me1newithhand7s:ubiquelambda.dev";
                        url = "https://ubiquelambda.dev";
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
  };
}
