{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "mitos" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            inputs."mitos".packages.${pkgs.stdenv.hostPlatform.system}."mitos"
            nixd
            ruff
            rust-analyzer
          ];

          xdg = {
            config = {
              files = {
                "nushell/autoload/mitos.nu" = {
                  text = ''
                    $env.EDITOR = "ms"
                    $env.config.buffer_editor = "ms"
                  '';
                };

                "mitos/config.toml" = {
                  generator = (pkgs.formats.toml {}).generate "mitos-config.toml";
                  value = {
                    editor = {
                      line-number = "relative";
                      cursorline = true;
                      auto-pairs = true;
                      auto-format = true;
                      auto-save = {
                        focus-lost = true;
                        after-delay = {
                          enable = true;
                          timeout = 3000;
                        };
                      };

                      soft-wrap = {
                        enable = true;
                      };

                      inline-diagnostics = {
                        cursor-line = "hint";
                      };

                      lsp = {
                        enable = true;
                        display-progress-messages = true;
                        display-inlay-hints = true;
                      };

                      cursor-shape = {
                        normal = "underline";
                        insert = "block";
                        select = "underline";
                      };
                    };
                  };
                };

                "mitos/languages.toml" = {
                  generator = (pkgs.formats.toml {}).generate "mitos-languages.toml";
                  value = {
                    language-server = {
                      "nixd" = {
                        command = lib.getExe pkgs.nixd;
                        args = [
                          "--inlay-hints=true"
                        ];
                      };

                      "ruff" = {
                        command = lib.getExe pkgs.ruff;
                        args = [
                          "server"
                        ];
                      };

                      "rust-lsp" = {
                        command = lib.getExe pkgs.rust-analyzer;
                      };

                      "nu-lsp" = {
                        command = lib.getExe pkgs.nushell;
                        args = [
                          "--lsp"
                        ];
                      };
                    };

                    language = let
                      formatter = {
                        command = "treefmt";
                        args = [
                          "--stdin"
                          "$f"
                        ];
                      };
                    in [
                      {
                        name = "nix";
                        auto-format = true;
                        language-servers = [
                          "nixd"
                        ];

                        inherit
                          formatter
                          ;
                      }

                      {
                        name = "python";
                        auto-format = true;
                        language-servers = [
                          "ruff"
                        ];

                        inherit
                          formatter
                          ;
                      }

                      {
                        name = "rust";
                        auto-format = true;
                        language-servers = [
                          "rust-lsp"
                        ];

                        inherit
                          formatter
                          ;
                      }

                      {
                        name = "nu";
                        auto-format = true;
                        language-servers = [
                          "nu-lsp"
                        ];

                        inherit
                          formatter
                          ;
                      }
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
      "mitos" = {
        flake = true;
        type = "github";
        owner = "mitos-editor";
        repo = "mitos";
      };
    };
  };
}
