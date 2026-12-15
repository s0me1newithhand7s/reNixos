{den, ...}: {
  den = {
    hosts = {
      "viola" = {
        system = "x86_64-linux";

        desktop = true;
        disk = "/dev/disk/by-id/ata-EAGET_SSD_256GB_EAGET20250505V00003";

        includes = with den.aspects; [
          dnsproxy
          disko
          gamemode
          gamescope
          greetd
          hjem
          irqbalance
          kmscon
          mesa-git
          ntpd-rs
          plymouth
          snapper
          steam
          usbguard
          udev
          tpm2
          uwsm
          lanzaboote
        ];
      };
    };

    aspects = {
      "viola" = {
        nixos = {
          config,
          pkgs,
          ...
        }: {
          boot = {
            kexec = {
              enable = false;
            };

            kernel = {
              sysctl = {
                "vm.swappiness" = 100;
                "vm.dirty_background_bytes" = 67108864;
                "vm.dirty_bytes" = 268435456;
                "vm.dirty_expire_centisecs" = 1500;
                "vm.dirty_writeback_centisecs" = 100;
                "vm.vfs_cache_pressure" = 50;
                "vm.max_map_count" = 1048576;

                "net.ipv6.conf.all.disable_ipv6" = 1;
                "net.ipv6.conf.default.disable_ipv6" = 1;
                "net.ipv6.conf.lo.disable_ipv6" = 1;
              };
            };

            kernelPackages = pkgs.linuxPackages_latest;

            extraModulePackages = with config.boot.kernelPackages; [
              rtl8821ce
              yt6801
            ];

            kernelParams = [
              "intel_pstate=active"
              "udev.log_priority=3"
              "quiet"
              "splash"
              "boot.shell_on_fail"
              "loglevel=3"
              "rd.systemd.show_status=false"
              "rd.udev.log_level=3"

              "page_alloc.shuffle=1"
              "page_poison=1"
              "slab_nomerge"

              "kernel.watchdog=0"
              "oops=panic"
            ];

            supportedFilesystems = {
              vfat = true;
              btrfs = true;
            };

            initrd = {
              kernelModules = [
                "ahci"
                "sd_mod"
                "xhci_pci"
                "i915"
              ];
            };

            consoleLogLevel = 0;
          };

          hardware = {
            enableAllFirmware = true;
            enableAllHardware = true;
            enableRedistributableFirmware = true;
            firmwareCompression = "zstd";

            cpu = {
              intel = {
                updateMicrocode = true;
              };
            };

            graphics = {
              enable = true;
              enable32Bit = true;
              extraPackages = with pkgs; [
                intel-media-driver
                vpl-gpu-rt
              ];
            };
          };

          services = {
            scx-loader = {
              config = {
                default_sched = "scx_eedvf";
              };
            };

            firewalld = {
              firewalld = {
                zones = {
                  "public" = {
                    interfaces = [
                      "enp0s1"
                    ];

                    services = [
                      "ssh"
                      "dns"
                      "http"
                      "https"
                      "smtp"
                      "smtps"
                      "smtp-submission"
                      "pop3"
                      "pop3s"
                      "imap"
                      "imaps"
                      "managesieve"
                    ];

                    ports = [
                      {
                        port = 80;
                        protocol = "udp";
                      }

                      {
                        port = 443;
                        protocol = "udp";
                      }

                      {
                        port = 25;
                        protocol = "udp";
                      }

                      {
                        port = 110;
                        protocol = "udp";
                      }

                      {
                        port = 143;
                        protocol = "udp";
                      }

                      {
                        port = 465;
                        protocol = "udp";
                      }

                      {
                        port = 587;
                        protocol = "udp";
                      }

                      {
                        port = 993;
                        protocol = "udp";
                      }

                      {
                        port = 995;
                        protocol = "udp";
                      }

                      {
                        port = 4190;
                        protocol = "udp";
                      }

                      {
                        port = 24;
                        protocol = "tcp";
                      }

                      {
                        port = 24;
                        protocol = "udp";
                      }

                      {
                        port = 3030;
                        protocol = "tcp";
                      }

                      {
                        port = 3030;
                        protocol = "udp";
                      }

                      {
                        port = 3100;
                        protocol = "tcp";
                      }

                      {
                        port = 3100;
                        protocol = "udp";
                      }

                      {
                        port = 4317;
                        protocol = "tcp";
                      }

                      {
                        port = 4317;
                        protocol = "udp";
                      }

                      {
                        port = 4318;
                        protocol = "tcp";
                      }

                      {
                        port = 4318;
                        protocol = "udp";
                      }

                      {
                        port = 4434;
                        protocol = "tcp";
                      }

                      {
                        port = 4434;
                        protocol = "udp";
                      }

                      {
                        port = 8080;
                        protocol = "tcp";
                      }

                      {
                        port = 8080;
                        protocol = "udp";
                      }

                      {
                        port = 8180;
                        protocol = "tcp";
                      }

                      {
                        port = 8443;
                        protocol = "tcp";
                      }

                      {
                        port = 8443;
                        protocol = "udp";
                      }

                      {
                        port = 8888;
                        protocol = "tcp";
                      }

                      {
                        port = 8888;
                        protocol = "udp";
                      }

                      {
                        port = 8980;
                        protocol = "tcp";
                      }

                      {
                        port = 8980;
                        protocol = "udp";
                      }

                      {
                        port = 9009;
                        protocol = "tcp";
                      }

                      {
                        port = 9009;
                        protocol = "udp";
                      }

                      {
                        port = 53350;
                        protocol = "tcp";
                      }

                      {
                        port = 53350;
                        protocol = "udp";
                      }

                      {
                        port = 53351;
                        protocol = "tcp";
                      }

                      {
                        port = 53351;
                        protocol = "udp";
                      }

                      {
                        port = 53353;
                        protocol = "tcp";
                      }

                      {
                        port = 53353;
                        protocol = "udp";
                      }

                      {
                        port = 25565;
                        protocol = "tcp";
                      }

                      {
                        port = 25565;
                        protocol = "udp";
                      }
                    ];
                  };

                  "internal" = {
                    interfaces = [
                      "wt0"
                    ];

                    services = [
                      "ssh"
                    ];

                    ports = [
                      {
                        port = 25;
                        protocol = "tcp";
                      }

                      {
                        port = 25;
                        protocol = "udp";
                      }

                      {
                        port = 6969;
                        protocol = "tcp";
                      }

                      {
                        port = 6969;
                        protocol = "udp";
                      }

                      {
                        port = 8080;
                        protocol = "tcp";
                      }

                      {
                        port = 8080;
                        protocol = "udp";
                      }

                      {
                        port = 8443;
                        protocol = "tcp";
                      }

                      {
                        port = 8443;
                        protocol = "udp";
                      }

                      {
                        port = 8980;
                        protocol = "tcp";
                      }

                      {
                        port = 8980;
                        protocol = "udp";
                      }

                      {
                        port = 53350;
                        protocol = "tcp";
                      }

                      {
                        port = 53350;
                        protocol = "udp";
                      }

                      {
                        port = 53351;
                        protocol = "tcp";
                      }

                      {
                        port = 53351;
                        protocol = "udp";
                      }

                      {
                        port = 53352;
                        protocol = "tcp";
                      }

                      {
                        port = 53352;
                        protocol = "udp";
                      }
                    ];
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
