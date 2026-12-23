{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "nix-index" = {
        nixos = {pkgs, ...}: {
          imports = [
            inputs."nix-index-database".nixosModules."default"
          ];

          programs = {
            command-not-found = {
              enable = false;
            };

            nix-index = {
              enable = true;
              package = inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.nix-index-with-small-db;
            };

            nix-index-database = {
              comma = {
                enable = true;
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "nix-index-database" = {
        type = "github";
        owner = "nix-community";
        repo = "nix-index-database";
      };
    };
  };
}
