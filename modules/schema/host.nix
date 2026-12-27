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
              bash
              binsh
              btrfs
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
              netbird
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
              greeter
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
              pcscd
              yubikey-touch-detector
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
