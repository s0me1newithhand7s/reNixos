{den, ...}: {
  den = {
    schema = {
      user = {
        classes = [
          "hjem"
        ];

        includes = with den.aspects; [
          atuin
          bat
          bottom
          broot
          carapace
          dua
          dust
          eza
          fd
          fish
          hyperfine
          mitos
          nix-index
          nushell
          procs
          ripgrep
          rsync
          sd
          starship
          tealdeer
          television
          tokei
          xh
          yazi
          zellij
          zoxide
        ];
      };
    };
  };
}
