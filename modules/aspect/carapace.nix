{den, ...}: {
  den = {
    aspects = {
      "carapace" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            carapace
          ];

          file = {
            xdg_config = {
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
}
