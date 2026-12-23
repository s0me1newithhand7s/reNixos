{den, ...}: {
  den = {
    aspects = {
      "zoxide" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            zoxide
          ];

          file = {
            xdg_config = {
              "nushell/autoload/zoxide.nu" = {
                source = pkgs.runCommand "zoxide-nu-init" {} ''
                  ${lib.getExe pkgs.zoxide} init nushell > $out
                '';
              };
            };
          };
        };
      };
    };
  };
}
