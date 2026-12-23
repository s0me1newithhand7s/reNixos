{den, ...}: {
  den = {
    aspects = {
      "eza" = {
        maid = {pkgs, ...}: {
          packages = with pkgs; [
            eza
          ];

          file = {
            xdg_config = {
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
}
