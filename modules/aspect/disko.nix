{inputs, ...}: {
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

          fileSystems = {
            "/persist" = {
              neededForBoot = true;
            };
          };

          disko = {
            devices = {
              nodev = {
                "/" = {
                  fsType = "tmpfs";
                  mountOptions = [
                    "defaults"
                    "size=4G"
                    "mode=755"
                  ];
                };
              };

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
                              lib.optionals (
                                (
                                  host.vm or false
                                )
                                == false
                              ) (
                                [
                                  "tpm2-device=auto"
                                  "tpm2-pin=true"
                                  "tpm-pcrs=0+2+7"
                                ]
                                ++ lib.optionals (
                                  (
                                    host.desktop or false
                                  )
                                  == true
                                ) [
                                  "fido2-device=auto"
                                  "fido-pin=true"
                                  "token-timeout=10s"
                                ]
                              );
                          };

                          content = {
                            type = "btrfs";
                            extraArgs = [
                              "-f"
                            ];

                            subvolumes = let
                              mountOptions = [
                                "compress=zstd:3"
                                "discard=async"
                                "noatime"
                              ];
                            in
                              {
                                "/nix" = {
                                  mountpoint = "/nix";
                                  inherit
                                    mountOptions
                                    ;
                                };

                                "/persist" = {
                                  mountpoint = "/persist";
                                  inherit
                                    mountOptions
                                    ;
                                };

                                "/persist/.snapshots" = {
                                  mountpoint = "/persist/.snapshots";
                                  inherit
                                    mountOptions
                                    ;
                                };

                                "/log" = {
                                  mountpoint = "/var/log";
                                  inherit
                                    mountOptions
                                    ;
                                };
                              }
                              // lib.optionalAttrs (
                                (
                                  host.desktop or false
                                )
                                == true
                              ) {
                                "/home" = {
                                  mountpoint = "/home";
                                  inherit
                                    mountOptions
                                    ;
                                };

                                "/home/.snapshots" = {
                                  mountpoint = "/home/.snapshots";
                                  inherit
                                    mountOptions
                                    ;
                                };

                                "/swap" = {
                                  swap = {
                                    swapfile = {
                                      size = host.ram;
                                      priority = "0";
                                      resumeDevice = true;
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
    };
  };

  flake-file = {
    inputs = {
      "disko" = {
        type = "github";
        owner = "nix-community";
        repo = "disko";
        ref = "latest";
      };
    };
  };
}
