{
  inputs,
  den,
  ...
}: {
  flake-file = {
    inputs = {
      "nixos-cli" = {
        type = "github";
        owner = "nix-community";
        repo = "nixos-cli";

        inputs = {
          "nixpkgs" = {
            follows = "nixpkgs";
          };
        };
      };
    };
  };

  den = {
    aspects = {
      "nixos-cli" = {
        nixos = {
          imports = [
            inputs."nixos-cli".nixosModules."nixos-cli"
          ];

          programs = {
            nixos-cli = {
              enable = true;
              activation-interface = {
                enable = true;
              };

              option-cache = {
                enable = true;
                exclude = [
                  "age"
                  "sops"
                ];
              };
            };
          };
        };
      };
    };
  };
}
