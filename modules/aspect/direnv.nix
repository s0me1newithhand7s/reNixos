{den, ...}: {
  den = {
    aspects = {
      "direnv" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            direnv
          ];

          xdg = {
            config = {
              files = {
                "direnv/lib/nix-direnv.sh" = {
                  source = "${pkgs.nix-direnv}/share/nix-direnv/direnvrc";
                };

                "direnv/direnv.toml" = {
                  generator = (pkgs.formats.toml {}).generate "direnv.toml";
                  value = {
                    global = {
                      hide_env_diff = true;
                    };
                  };
                };

                "nushell/autoload/direnv.nu" = {
                  text = ''
                    $env.config = ($env.config | upsert hooks.env_change.PWD { |config|
                      let existing = ($config.hooks.env_change.PWD? | default [])
                      $existing | append { ||
                        if (which direnv | is-empty) { return }
                        ${lib.getExe pkgs.direnv} export json | from json | default {} | load-env
                      }
                    })
                  '';
                };
              };
            };
          };
        };
      };
    };
  };
}
