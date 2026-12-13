{den, ...}: {
  den = {
    aspects = {
      "console" = {
        nixos = {pkgs, ...}: {
          console = {
            useXkbConfig = true;
            earlySetup = true;
            font = "ter-v28n";
            packages = with pkgs; [
              terminus_font
            ];
          };
        };
      };
    };
  };
}
