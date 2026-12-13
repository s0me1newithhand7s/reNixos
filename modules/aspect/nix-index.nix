{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "nix-index" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = [
            inputs."nix-index-database".packages.${pkgs.stdenv.hostPlatform.system}."nix-index-with-db"
            inputs."nix-index-database".packages.${pkgs.stdenv.hostPlatform.system}."comma-with-db"
          ];

          xdg = {
            config = {
              files = {
                "nushell/autoload/nix-index.nu" = {
                  text = ''
                    $env.config = ($env.config | upsert hooks.command_not_found {

                      |cmd_name| (
                        try {
                          let attrs = (${lib.getExe' inputs."nix-index-database".packages.${pkgs.stdenv.hostPlatform.system}."nix-index-with-db" "nix-locate"} --minimal --no-group --type x --type s --top-level --whole-name --at-root $"/bin/($cmd_name)")
                          if ($attrs | is-empty) {
                            null
                          } else {
                            $"The program '($cmd_name)' is currently not installed. It is provided by several packages. You can install it by typing:\n  nix-shell -p ($attrs | lines | first)"
                          }
                        }
                      )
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

  flake-file = {
    inputs = {
      "nix-index-database" = {
        type = "github";
        owner = "nix-community";
        repo = "nix-index-database";
      };
    };
  };
}
