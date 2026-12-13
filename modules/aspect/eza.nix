{den, ...}: {
  den = {
    aspects = {
      "eza" = {
        hjem = {pkgs, ...}: {
          programs = with pkgs; [
            eza
          ];

          xdg = {
            config = {
              files = {
                "nushell/autoload/eza.nu" = {
                  text = ''
                    $env.EZA_ICONS_AUTO = "1"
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
