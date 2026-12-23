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

                "typstyle" = {
                  enable = true;
                  priority = 2;
                  includes = [
                    "*.typ"
                  ];
                };
              };

              settings = {
                global = {
                  on-unmatched = "warn";
                  excludes = [
                    "secrets/*"
                    ".sops.yaml"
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

              "typstyle" = {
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
              "hyprland"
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

        inputs = {
          "nixpkgs" = {
            follows = "nixpkgs";
          };
        };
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

      "treefmt-nix" = {
        type = "github";
        owner = "numtide";
        repo = "treefmt-nix";

        inputs = {
          "nixpkgs" = {
            follows = "nixpkgs";
          };
        };
      };
    };
  };
}
