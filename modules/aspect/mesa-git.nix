{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "mesa-git" = {
        nixos = {
          imports = [
            inputs."chaotic".nixosModules."default"
          ];

          chaotic = {
            mesa-git = {
              enable = true;
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "chaotic" = {
        type = "github";
        owner = "chaotic-cx";
        repo = "nyx";
        ref = "nyxpkgs-unstable";
        inputs = {
          "nixpkgs" = {
            autoFollow = false;
          };
        };
      };
    };

    nixConfig = {
      extra-substituters = [
        "https://chaotic-nyx.cachix.org"
      ];

      extra-trusted-public-keys = [
        "chaotic-nyx.cachix.org-1:HfnXSw4pj95iI/n17rIDy40agHj12WfF+Gqk6SonIT8="
      ];
    };
  };
}
