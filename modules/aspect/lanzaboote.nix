{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "lanzaboote" = {
        nixos = {lib, ...}: {
          imports = [
            inputs."lanzaboote".nixosModules."lanzaboote"
          ];

          boot = {
            loader = {
              systemd-boot = {
                enable = lib.mkForce false;
              };
            };

            lanzaboote = {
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

          preservation = {
            preserveAt = {
              "/persist" = {
                directories = [
                  "/var/lib/sbctl"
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
