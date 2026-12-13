{
  inputs,
  den,
}: {
  den = {
    aspects = {
      "hjem" = {
        nixos = {
          hjem = {
            clobberByDefault = true;
            specialArgs = {
              inherit
                self
                ;
            };
          };
        };

        hjem = {
          environment = {
            sessionVariables = {
              GTK_USE_PORTAL = "1";
              XCURSOR_THEME = "Bibata-Modern-Amber";
              XCURSOR_SIZE = "20";
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "hjem" = {
        type = "github";
        owner = "feel-co";
        repo = "hjem";
      };
    };
  };
}
