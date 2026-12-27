{inputs, ...}: {
  imports = [
    inputs."devenv".flakeModule
  ];

  perSystem = {
    config,
    pkgs,
    ...
  }: {
    devenv = {
      shells = {
        "default" = {
          treefmt = {
            enable = true;

            config = {
              programs = {
                "alejandra" = {
                  enable = true;
                  priority = 1;
                  includes = [
                    "*.nix"
                  ];
                };

                "statix" = {
                  enable = true;
                  priority = 1;
                  includes = [
                    "*.nix"
                  ];
                };

                "deadnix" = {
                  enable = true;
                  priority = 1;
                  includes = [
                    "*.nix"
                  ];
                };
              };

              settings = {
                global = {
                  on-unmatched = "warn";
                  excludes = [
                    "secrets/*"
                    ".gitignore"
                  ];
                };
              };
            };
          };

          git-hooks = {
            package = pkgs.prek;
            gitPackage = pkgs.gitMinimal;

            hooks = {
              "alejandra" = {
                enable = true;
                settings = {
                  verbosity = "quiet";
                  check = true;
                };
              };

              "deadnix" = {
                enable = true;
                settings = {
                  edit = false;
                };
              };

              "statix" = {
                enable = true;
              };

              "gitlint" = {
                enable = true;
              };
            };
          };

          enterTest = ''
            prek run --all-files --fail-fast ;
          '';

          cachix = {
            enable = true;

            pull = [
              "nix-community"
              "chaotic-cx"
              "ghostty"
              "devenv"
              "zellij"
              "helix"
              "yazi"
              "amoret"
              "finix"
              "hermia"
            ];
          };

          packages = [
            pkgs.cachix
            config.agenix-rekey.package
          ];

          languages = {
            nix = {
              enable = true;
              lsp = {
                enable = true;
                package = pkgs.nixd;
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "devenv" = {
        type = "github";
        owner = "cachix";
        repo = "devenv";
      };

      "devenv-root" = {
        flake = false;
        url = "file+file:///dev/null";
      };

      "nix2container" = {
        type = "github";
        owner = "nlewo";
        repo = "nix2container";
      };

      "mk-shell-bin" = {
        type = "github";
        owner = "rrbutani";
        repo = "nix-mk-shell-bin";
      };

      "git-hooks" = {
        type = "github";
        owner = "cachix";
        repo = "git-hooks.nix";
      };

      "treefmt-nix" = {
        type = "github";
        owner = "numtide";
        repo = "treefmt-nix";
      };
    };
  };
}
