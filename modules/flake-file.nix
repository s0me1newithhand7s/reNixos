{inputs, ...}: {
  imports = [
    inputs."flake-file".flakeModules.default
  ];

  flake-file = {
    auto-follow = {
      enable = true;
    };

    outputs = "dendritic";

    inputs = {
      "nixpkgs" = {
        type = "github";
        owner = "nixos";
        repo = "nixpkgs";
        ref = "nixos-unstable";
      };

      "flake-parts" = {
        type = "github";
        owner = "hercules-ci";
        repo = "flake-parts";
      };

      "flake-file" = {
        type = "github";
        owner = "denful";
        repo = "flake-file";
      };

      "import-tree" = {
        type = "github";
        owner = "denful";
        repo = "import-tree";
      };

      "den" = {
        type = "github";
        owner = "denful";
        repo = "den";
      };
    };
  };
}
