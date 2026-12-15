{den, ...}: {
  den = {
    schema = {
      user = {
        classes = [
          "hjem"
        ];

        includes = with den.aspects; [
          atuin
          broot
          carapace
          eza
          fish
          hjem
          homePackages
          mitos
          nix-index
          nushell
          starship
          tealdeer
          yazi
          zellij
          zoxide
        ];
      };
    };
  };
}
