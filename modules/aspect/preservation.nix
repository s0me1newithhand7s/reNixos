{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "preservation" = {
        nixos = {
          host,
          lib,
          ...
        }: {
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

          systemd = {
            tmpfiles = {
              rules =
                lib.optionals (
                  (
                    host.desktop or false
                  )
                  == true
                ) [
                  "d /home/${host.user}/.local 0755 ${host.user} users -"
                  "d /home/${host.user}/.local/share 0755 ${host.user} users -"
                  "d /home/${host.user}/.local/share/Steam 0755 ${host.user} users -"
                ];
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
