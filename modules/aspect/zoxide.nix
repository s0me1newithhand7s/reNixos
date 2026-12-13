{den, ...}: {
  den = {
    aspects = {
      "zoxide" = {
        hjem = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            zoxide
          ];

          xdg = {
            config = {
              files = {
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
  };
}
