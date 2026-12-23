{den, ...}: {
  den = {
    hosts = {
      "wanda" = {
        system = "x86_64-linux";
        wsl = {
          enable = true;
        };
      };
    };

    aspects = {
      "wanda" = {
        excludes = with den.aspects; [
          disko
          dnsproxy
          firewalld
          initrd
          logind
          nftables
          ntpd-rs
          scx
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
