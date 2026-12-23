{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "amoret" = {
        maid = {pkgs, ...}: {
          packages = [
            inputs.amoret.packages.${pkgs.stdenv.hostPlatform.system}.amoret
          ];
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "amoret" = {
        type = "github";
        owner = "s0me1newithhand7s";
        repo = "amoret";
      };
    };
  };
}
