{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "spicetify" = {
        nixos = {pkgs, ...}: {
          imports = [
            inputs."spicetify-nix".nixosModules.default
          ];

          programs = {
            spicetify = {
              enable = true;

              enabledExtensions = with inputs."spicetify-nix".legacyPackages.${pkgs.stdenv.hostPlatform.system}.extensions; [
                adblockify
                hidePodcasts
                shuffle
              ];
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "spicetify-nix" = {
        type = "github";
        owner = "Gerg-L";
        repo = "spicetify-nix";
      };
    };
  };
}
