_: {
  den = {
    aspects = {
      "git" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            gitMinimal
          ];

          file = {
            xdg_config = {
              "git/config" = {
                source = (pkgs.formats.gitIni {}).generate "git-config" {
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
}
