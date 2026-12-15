{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "lanzaboote" = {
        nixos = {
          imports = [
            inputs."lanzaboote".nixosModules."lanzaboote"
          ];

          boot = {
            lanzeboote = {
              enable = true;
              configurationLimit = 2;
              pkiBundle = "/var/lib/sbctl";
              sortKey = "nixos";
              autoGenerateKeys = {
                enable = true;
              };

              settings = {
                timeout = 2;
                editor = false;
              };

              measuredBoot = {
                enable = true;
                pcrs = [
                  0
                  2
                  7
                ];
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "lanzaboote" = {
        type = "github";
        owner = "nix-community";
        repo = "lanzaboote";
        ref = "v1.2.0";
      };
    };
  };
}
