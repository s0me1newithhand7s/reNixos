{den, ...}: {
  den = {
    aspects = {
      "broot" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            broot
          ];

          xdg = {
            config = {
              files = {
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
  };
}
