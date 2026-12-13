{den, ...}: {
  den = {
    aspects = {
      "git" = {
        hjem = {
          pkgs,
          osConfig,
          ...
        }: {
          packages = with pkgs; [
            git
          ];

          xdg = {
            config = {
              files = {
                "git/config" = {
                  generator = (pkgs.formats.gitIni {}).generate "git-config";
                  value = {
                    user = {
                      email = "hand7s@proton.me";
                      name = "s0me1neWithhand7s";
                    };

                    gpg = {
                      format = "ssh";
                    };

                    commit = {
                      gpgSign = true;
                    };

                    push = {
                      autoSetupRemote = true;
                    };

                    fetch = {
                      prune = true;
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
