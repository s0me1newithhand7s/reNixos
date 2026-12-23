{den, ...}: {
  den = {
    aspects = {
      "corePackages" = {
        nixos = {
          pkgs,
          lib,
          ...
        }: {
          environment = {
            corePackages = with pkgs;
              lib.mkForce [
                attr
                gawk
                getconf
                getent
                kmod
                libcap
                mkpasswd
                ncurses
                patch
                shadow
                util-linux
                uutils-acl
                uutils-coreutils-noprefix
                uutils-diffutils
                uutils-findutils
                uutils-hostname
                uutils-procps
                uutils-sed
              ];
          };
        };
      };
    };
  };
}
