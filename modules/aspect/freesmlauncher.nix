{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "freesmlauncher" = {
        maid = {pkgs, ...}: {
          packages = [
            (
              inputs."freesm".packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher.override {
                jdks = inputs."freesm".packages.${pkgs.stdenv.hostPlatform.system}.jvmPack.temurin;
              }
            )
          ];
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "freesm" = {
        type = "github";
        owner = "freesmteam";
        repo = "freesmlauncher";
      };
    };
  };
}
