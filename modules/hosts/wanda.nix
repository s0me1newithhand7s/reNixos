{den, ...}: {
  den = {
    hosts = {
      "wanda" = {
        system = "x86_64-linux";
        wsl = {
          enable = true;
        };

        includes = with den.aspects; [
          hjem
        ];
      };
    };

    aspects = {
      "wanda" = {
        excludes = with den.aspects; [
          console
          firewalld
          initrd
          logind
          nftables
          rtkit
          scx
          xserver
          zram
        ];

        nixos = {
          wsl = {
            defaultUser = "hand7s";
            startMenuLaunchers = true;
            useWindowsDriver = true;
          };
        };
      };
    };
  };
}
