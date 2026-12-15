{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "ghostty" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = [
            inputs."ghostty".packages.${pkgs.stdenv.hostPlatform.system}."ghostty"
          ];

          xdg = {
            config = {
              files = {
                "ghostty/config" = {
                  text =
                    lib.generators.toKeyValue {
                      mkKeyValue = lib.generators.mkKeyValueDefault {} " = ";
                      listsAsDuplicateKeys = true;
                    } {
                      theme = "noctalia";
                      bell-features = "system";
                      command = "nu";
                      background-blur = true;
                      confirm-close-surface = false;
                      cursor-style-blink = true;
                      cursor-style = "bar";
                      mouse-hide-while-typing = true;
                      working-directory = "home";
                      window-save-state = "never";
                      window-inherit-working-directory = false;
                      keybind = [
                        "ctrl+shift+d=new_split:right"
                        "ctrl+shift+a=new_split:down"
                      ];
                    };
                };
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "ghostty" = {
        type = "github";
        owner = "ghostty-org";
        repo = "ghostty";
      };
    };

    nixConfig = {
      extra-substituters = [
        "https://ghostty.cachix.org"
      ];

      extra-trusted-public-keys = [
        "ghostty.cachix.org-1:QB389yTa6gTyneehvqG58y0WnHjQOqgnA+wBnpWWxns="
      ];
    };
  };
}
