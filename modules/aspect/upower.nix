{den, ...}: {
  den = {
    aspects = {
      "upower" = {
        nixos = {
          services = {
            upower = {
              enable = true;
              percentageLow = 15;
              percentageCritical = 5;
              percentageAction = 3;
              criticalPowerAction = "PowerOff";
            };
          };
        };
      };
    };
  };
}
