{den, ...}: {
  den = {
    aspects = {
      "steam" = {
        nixos = {pkgs, ...}: {
          programs = {
            steam = {
              enable = true;
              extraCompatPackages = with pkgs; [
                proton-ge-bin
                proton-cachyos-bin
                proton-wineland-bin
                proton-wineland-wow64-bin
              ];

              protontricks = {
                enable = true;
              };
            };
          };
        };
      };
    };
  };
}
