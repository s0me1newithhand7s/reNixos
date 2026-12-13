{den, ...}: {
  den = {
    schema = {
      host = {
        includes = with den.aspects; [
          age
          bash
          binsh
          console
          corePackages
          defaultPackages
          documentation
          firewalld
          hjem
          i18n
          initrd
          loginDefs
          logind
          nano
          nftables
          nh
          nix
          nixos-cli
          oomd
          polkit
          rtkit
          run0
          scx
          sops
          stylix
          tmp
          xserver
          zram
        ];

        users = {
          "hand7s" = {};
        };
      };
    };
  };
}
