{den, ...}: {
  den = {
    schema = {
      user = {
        classes = [
          "maid"
        ];

        includes = with den.aspects; [
          atuin
          broot
          carapace
          eza
          fish
          homePackages
          mitos
          nushell
          spicetify
          starship
          tealdeer
          xdg
          yazi
          zellij
          zoxide
        ];
      };
    };
  };
}
