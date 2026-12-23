{den, ...}: {
  den = {
    aspects = {
      "broot" = {
        maid = {
          pkgs,
          lib,
          ...
        }: {
          packages = with pkgs; [
            broot
          ];

          file = {
            xdg_config = {
              "nushell/autoload/broot.nu" = {
                source = pkgs.runCommand "broot-nu-init" {} ''
                  ${lib.getExe pkgs.broot} --print-shell-function nushell > $out
                '';
              };
            };
          };
        };
      };
    };
  };
}
