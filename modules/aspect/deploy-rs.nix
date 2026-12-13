{den, ...}: {
  den = {
    aspects = {
      "deploy-rs" = {
        hjem = {pkgs, ...}: {
          packages = with pkgs; [
            deploy-rs
          ];
        };
      };
    };
  };
}
