{den, ...}: {
  den = {
    aspects = {
      "fish" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            fish
          ];

          xdg = {
            config = {
              files = {
                "carapace/bridge/fish/config.fish" = {
                  text = ''
                    for f in ~/.config/fish/completions/*.fish
                      test -f "$f"; and source "$f"
                    end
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
