{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "amoret" = {
        hjem = {
          packages = [
            amoret
          ];
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "amoret" = {
        type = "github";
        owner = "s0me1newithhand7s";
        repo = "amoret";
      };
    };
  };
}
