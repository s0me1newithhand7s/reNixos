{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "tidemail" = {
        maid = {pkgs, ...}: {
          packages = [
            inputs.tidemail.packages.${pkgs.stdenv.hostPlatform.system}.default
          ];
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "tidemail" = {
        type = "github";
        owner = "allisonhere";
        repo = "tidemail";
      };
    };
  };
}
