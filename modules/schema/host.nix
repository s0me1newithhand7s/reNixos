{den, ...}: {
  den = {
    schema = {
      host = {
        host,
        lib,
        ...
      }: {
        includes =
          [
            den.batteries.user-aspects
          ]
          ++ (
            with den.aspects; [
              age
              bash
              binsh
              console
              corePackages
              defaultPackages
              disko
              dnsproxy
              documentation
              firewalld
              i18n
              initrd
              loginDefs
              logind
              nano
              nftables
              nh
              nix
              nix-index
              nixos-cli
              ntpd-rs
              oomd
              polkit
              preservation
              run0
              scx
              stylix
              tmp
              xserver
              zram
            ]
          )
          ++ lib.optionals (
            host.desktop or false
          ) (
            with den.aspects; [
              gamemode
              gamescope
              greetd
              irqbalance
              kmscon
              mesa-git
              plymouth
              rtkit
              snapper
              steam
              udev
              uwsm
              throne
              tuned
              bluetooth
            ]
          );

        users = {
          "hand7s" = {};
          "root" = {};
        };
      };
    };
  };
}
