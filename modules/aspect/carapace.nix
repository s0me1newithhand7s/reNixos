{den, ...}: {
  den = {
    aspects = {
      "carapace" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            carapace
          ];

          xdg = {
            config = {
              files = {
                "nushell/autoload/carapace.nu" = {
                  source = pkgs.runCommand "carapace-nu-init" {} ''
                    echo '$env.CARAPACE_BRIDGES = "fish"' > $out
                    ${lib.getExe pkgs.carapace} _carapace nushell >> $out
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
