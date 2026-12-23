{den, ...}: {
  den = {
    aspects = {
      "fish" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            fish
          ];

          file = {
            xdg_config = {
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
}
