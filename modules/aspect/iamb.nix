{den, ...}: {
  den = {
    aspects = {
      "iamb" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            iamb
          ];

          file = {
            xdg_config = {
              "iamb/config.toml" = {
                source = (pkgs.formats.toml {}).generate "iamb-config.toml" {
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
}
