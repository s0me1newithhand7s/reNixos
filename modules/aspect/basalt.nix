{inputs, ...}: {
  den = {
    aspects = {
      "basalt" = {
        maid = {pkgs, ...}: {
          packages = [
            inputs.basalt.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "basalt" = {
        type = "github";
        owner = "basalt-rs";
        repo = "basalt-cli";
      };
    };
  };
}
