{
  config,
  den,
  ...
}: {
  flake-file = {
    nixConfig = {
      max-jobs = "auto";
      builders = "";
      require-sigs = true;
      sandbox = true;
      sandbox-fallback = false;
      auto-optimise-store = true;

      allowed-users = [
        "@wheel"
      ];

      trusted-users = [
        "root"
      ];

      experimental-features = [
        "nix-command"
        "flakes"
      ];

      extra-substituters = [
        "https://cache.nixos.org"
      ];

      extra-trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
    };
  };

  den = {
    aspects = {
      "nix" = {
        nixos = {pkgs, ...}: {
          nixpkgs = {
            config = {
              allowUnfree = true;
            };
          };

          nix = {
            channel = {
              enable = false;
            };

            package = with pkgs.nixVersions; git;
            settings = config."flake-file".nixConfig;
          };
        };
      };
    };
  };
}
