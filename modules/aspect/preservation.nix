{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "preservation" = {
        nixos = {...}: {
          imports = [
            inputs."preservation".nixosModules."preservation"
          ];

          preservation = {
            enable = true;
            preserveAt = {
              "/persist" = {
                files = [
                  {
                    file = "/etc/machine-id";
                    inInitrd = true;
                  }
                ];

                directories = [
                  {
                    directory = "/var/lib/nixos";
                    inInitrd = true;
                  }
                  "/var/lib/systemd/coredump"
                  "/var/lib/systemd/timers"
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
      "preservation" = {
        type = "github";
        owner = "nix-community";
        repo = "preservation";
      };
    };
  };
}
