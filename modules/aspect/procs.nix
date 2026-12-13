{den, ...}: {
  den = {
    aspects = {
      "procs" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            procs
          ];
        };
      };
    };
  };
}
