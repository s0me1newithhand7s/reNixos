# DO-NOT-EDIT. This file was auto-generated using github:denful/flake-file.
# Use `nix run .#write-flake` to regenerate it.
{
  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);

  nixConfig = {
    allowed-users = ["@wheel"];
    auto-optimise-store = true;
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    extra-substituters = [
      "https://cache.nixos.org"
      "https://chaotic-nyx.cachix.org"
      "https://ghostty.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "chaotic-nyx.cachix.org-1:HfnXSw4pj95iI/n17rIDy40agHj12WfF+Gqk6SonIT8="
      "ghostty.cachix.org-1:QB389yTa6gTyneehvqG58y0WnHjQOqgnA+wBnpWWxns="
    ];
    max-jobs = "auto";
    require-sigs = true;
    sandbox = true;
    sandbox-fallback = false;
  };

  inputs = {
    agenix = {
      type = "github";
      owner = "yaxitech";
      repo = "ragenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix-rekey = {
      type = "github";
      owner = "oddlama";
      repo = "agenix-rekey";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
    };
    amoret = {
      type = "github";
      owner = "s0me1newithhand7s";
      repo = "amoret";
      inputs = {
        cachix.inputs = {
          devenv.follows = "devenv";
          git-hooks.follows = "git-hooks";
        };
        devenv.follows = "devenv";
        devenv-root.follows = "devenv-root";
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
    };
    basalt = {
      type = "github";
      owner = "basalt-rs";
      repo = "basalt-cli";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    chaotic = {
      type = "github";
      owner = "chaotic-cx";
      repo = "nyx";
      ref = "nyxpkgs-unstable";
      inputs.home-manager.inputs.nixpkgs.follows = "nixpkgs";
    };
    den = {
      type = "github";
      owner = "denful";
      repo = "den";
    };
    devenv = {
      type = "github";
      owner = "cachix";
      repo = "devenv";
      inputs = {
        flake-parts.follows = "flake-parts";
        ghostty.follows = "ghostty";
        git-hooks.follows = "git-hooks";
        nixd.inputs.treefmt-nix.follows = "treefmt-nix";
        nixpkgs.follows = "nixpkgs";
      };
    };
    devenv-root = {
      url = "file+file:///dev/null";
      flake = false;
    };
    disko = {
      type = "github";
      owner = "nix-community";
      repo = "disko";
      ref = "latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-file = {
      type = "github";
      owner = "denful";
      repo = "flake-file";
    };
    flake-parts = {
      type = "github";
      owner = "hercules-ci";
      repo = "flake-parts";
    };
    freesm = {
      type = "github";
      owner = "freesmteam";
      repo = "freesmlauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ghostty = {
      type = "github";
      owner = "ghostty-org";
      repo = "ghostty";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    git-hooks = {
      type = "github";
      owner = "cachix";
      repo = "git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    import-tree = {
      type = "github";
      owner = "denful";
      repo = "import-tree";
    };
    lanzaboote = {
      type = "github";
      owner = "nix-community";
      repo = "lanzaboote";
      ref = "v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    llm-agents = {
      type = "github";
      owner = "numtide";
      repo = "llm-agents.nix";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    mitos = {
      type = "github";
      owner = "mitos-editor";
      repo = "mitos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mk-shell-bin = {
      type = "github";
      owner = "rrbutani";
      repo = "nix-mk-shell-bin";
    };
    nix-index-database = {
      type = "github";
      owner = "nix-community";
      repo = "nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-maid = {
      type = "git";
      url = "https://codeberg.org/viperml/nix-maid";
    };
    nix2container = {
      type = "github";
      owner = "nlewo";
      repo = "nix2container";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-cli = {
      type = "github";
      owner = "nix-community";
      repo = "nixos-cli";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    nixos-wsl = {
      type = "github";
      owner = "nix-community";
      repo = "nixos-wsl";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs = {
      type = "github";
      owner = "nixos";
      repo = "nixpkgs";
      ref = "nixos-unstable-small";
    };
    noctalia = {
      type = "github";
      owner = "noctalia-dev";
      repo = "noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    preservation = {
      type = "github";
      owner = "nix-community";
      repo = "preservation";
    };
    spicetify-nix = {
      type = "github";
      owner = "Gerg-L";
      repo = "spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      type = "github";
      owner = "nix-community";
      repo = "stylix";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    tidemail = {
      type = "github";
      owner = "allisonhere";
      repo = "tidemail";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      type = "github";
      owner = "numtide";
      repo = "treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    tv-yazi = {
      type = "github";
      owner = "cap153";
      repo = "tv.yazi";
      flake = false;
    };
    umbriel = {
      type = "github";
      owner = "noctalia-dev";
      repo = "umbriel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    yazi = {
      type = "github";
      owner = "sxyazi";
      repo = "yazi";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
