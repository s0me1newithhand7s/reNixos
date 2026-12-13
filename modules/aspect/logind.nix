{den, ...}: {
  den = {
    aspects = {
      "logind" = {
        nixos = {
          services = {
            logind = {
              settings = {
                Login = {
                  NAutoVTs = 2;
                  ReserveVT = 2;
                };
              };
            };
          };
        };
      };
    };
  };
}
