{den, ...}: {
  den = {
    aspects = {
      "pwvucontrol" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            pwvucontrol
          ];
        };
      };
    };
  };
}
