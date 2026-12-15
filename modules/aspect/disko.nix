{
  inputs,
  den,
  ...
}: {
  den = {
    aspects = {
      "disko" = {
        nixos = {
          host,
          lib,
          ...
        }: {
          imports = [
            inputs."disko".nixosModules."disko"
          ];

          disko = {
            devices = {
              disk = {
                "main" = {
                  device = host.disk;
                  type = "disk";
                  content = {
                    type = "gpt";
                    partitions = {
                      ESP = {
                        type = "EF00";
                        size = "1024M";
                        name = "boot";
                        content = {
                          type = "filesystem";
                          format = "vfat";
                          mountpoint = "/boot";
                          mountOptions = [
                            "umask=0077"
                            "noexec"
                            "nosuid"
                            "nodev"
                            "errors=remount-ro"
                            "rw"
                          ];
                        };
                      };

                      luks = {
                        size = "100%";
                        content = {
                          type = "luks";
                          name = "crypted";
                          extraFormatArgs = [
                            "--cipher aes-xts-plain64"
                            "--hash sha512"
                            "--key-size 512"
                            "--iter-time 2000"
                          ];

                          settings = {
                            allowDiscards = true;
                            crypttabExtraOpts =
                              [
                                "tpm2-device=auto"
                                "tpm2-pin=true"
                                "tpm-pcrs=0+2+7"
                              ]
                              ++ lib.optional (
                                host.desktop == true
                              ) [
                                "fido2-device=auto"
                                "fido-pin=true"
                                "token-timeout=10s"
                              ];
                          };

                          content = {
                            type = "btrfs";
                            extraArgs = [
                              "-f"
                            ];

                            subvolumes = let
                              mountOptions = [
                                "compress=zstd:3"
                                "noatime"
                                "discard=async"
                              ];
                            in {
                              "/root" = {
                                mountpoint = "/";
                                inherit
                                  mountOptions
                                  ;
                              };

                              "/home" = {
                                mountpoint = "/home";
                                inherit
                                  mountOptions
                                  ;
                              };

                              "/nix" = {
                                mountpoint = "/nix";
                                inherit
                                  mountOptions
                                  ;
                              };
                            };
                          };
                        };
                      };
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  };

  flake-file = {
    inputs = {
      "disko" = {
        type = "github";
        owner = "nix-community";
        repo = "disko";
        ref = "latets";
      };
    };
  };
}
