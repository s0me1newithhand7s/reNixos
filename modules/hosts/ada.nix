{den, ...}: {
  den = {
    hosts = {
      "ada" = {
        system = "x86_64-linux";
        includes = with den.aspects; [
          dnsproxy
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

        aspects = {
          "ada" = {
            includes = with den; [
              aspects.umbriel
              batteries.host-aspects
            ];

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
                    "dev.tty.ldisc_autoload" = 0;
                    "fs.inotify.max_user_instances" = 524288;
                    "fs.inotify.max_user_watches" = 524288;
                    "fs.protected_fifos" = 2;
                    "fs.protected_hardlinks" = 1;
                    "fs.protected_regular" = 2;
                    "fs.protected_symlinks" = 1;
                    "fs.suid_dumpable" = 0;
                    "kernel.dmesg_restrict" = 1;
                    "kernel.kptr_restrict" = 2;
                    "kernel.perf_event_paranoid" = 3;
                    "kernel.randomize_va_space" = 2;
                    "kernel.watchdog" = 0;
                    "kernel.yama.ptrace_scope" = 2;
                    "net.core.bpf_jit_harden" = 1;
                    "net.ipv4.conf.all.accept_source_route" = 0;
                    "net.ipv4.conf.all.accept_redirects" = 0;
                    "net.ipv4.conf.all.log_martians" = 1;
                    "net.ipv4.conf.all.rp_filter" = 1;
                    "net.ipv4.conf.all.secure_redirects" = 0;
                    "net.ipv4.conf.default.accept_source_route" = 0;
                    "net.ipv4.conf.default.accept_redirects" = 0;
                    "net.ipv4.conf.default.log_martians" = 1;
                    "net.ipv4.conf.default.rp_filter" = 1;
                    "net.ipv4.conf.default.secure_redirects" = 0;
                    "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
                    "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
                    "net.ipv4.tcp_rfc1337" = 1;
                    "net.ipv4.tcp_syncookies" = 1;
                    "net.ipv6.conf.all.accept_source_route" = 0;
                    "net.ipv6.conf.all.accept_ra_rt_info_max_plen" = 0;
                    "net.ipv6.conf.all.accept_redirects" = 0;
                    "net.ipv6.conf.all.rp_filter" = 1;
                    "net.ipv6.conf.default.accept_source_route" = 0;
                    "net.ipv6.conf.default.accept_ra_rt_info_max_plen" = 0;
                    "net.ipv6.conf.default.accept_redirects" = 0;
                    "net.ipv6.conf.default.rp_filter" = 1;
                    "net.ipv6.icmp.echo_ignore_anycast" = 1;
                    "net.ipv6.icmp.echo_ignore_multicast" = 1;
                    "vm.dirty_background_bytes" = 67108864;
                    "vm.dirty_bytes" = 268435456;
                    "vm.dirty_expire_centisecs" = 1500;
                    "vm.dirty_writeback_centisecs" = 100;
                    "vm.max_map_count" = 1048576;
                    "vm.mmap_rnd_bits" = 32;
                    "vm.mmap_rnd_compat_bits" = 16;
                    "vm.page-cluster" = 0;
                    "vm.swappiness" = 180;
                    "vm.vfs_cache_pressure" = 50;
                  };
                };

                kernelPackages = pkgs.linuxPackages_latest;

                extraModulePackages = with config.boot.kernelPackages; [
                  v4l2loopback
                ];

                kernelModules = [
                  "amdgpu"
                  "ntsync"
                  "v4l2loopback"
                ];

                kernelParams = [
                  "amd_pstate=active"
                  "video=DP-1:1920x1080@180D,rotate=270"
                  "video=DP-2:2560x1440@165D"
                  "iommu=pt"
                  "amdgpu.gpu_recovery=1"
                  "amdgpu.dcdebugmask=0x10"
                  "amdgpu.sg_display=0"
                  "quiet"
                  "splash"
                  "boot.shell_on_fail"
                  "loglevel=3"
                  "rd.systemd.show_status=false"
                  "rd.udev.log_level=3"
                  "udev.log_priority=3"
                  "mitigations=auto"
                  "lockdown=integrity"
                  "init_on_alloc=1"
                  "init_on_free=1"
                  "slab_nomerge"
                  "page_alloc.shuffle=1"
                  "vsyscall=none"
                  "oops=panic"
                  "lsm=landlock,yama,bpf"
                ];

                supportedFilesystems = {
                  vfat = true;
                  btrfs = true;
                };

                initrd = {
                  kernelModules = [
                    "r8169"
                    "xhci_pci"
                    "nvme"
                    "usbhid"
                  ];
                };

                consoleLogLevel = 0;
              };

              hardware = {
                enableAllFirmware = true;
                enableAllHardware = true;
                enableRedistributableFirmware = true;
                firmwareCompression = "zstd";
                amdgpu = {
                  initrd = {
                    enable = true;
                  };
                };

                bluetooth = {
                  enable = true;
                };

                cpu = {
                  amd = {
                    updateMicrocode = true;
                    ryzen-smu = {
                      enable = true;
                    };
                  };
                };

                graphics = {
                  enable = true;
                  enable32Bit = true;
                };

                i2c = {
                  enable = true;
                };
              };

              services = {
                scx-loader = {
                  config = {
                    default_sched = "scx_cosmos";
                    default_mode = "LowLatency";
                  };
                };
              };

              programs = {
                throne = {
                  enable = true;
                  tunMode = {
                    enable = true;
                    setuid = true;
                  };
                };
              };

              disko = {
                devices = {
                  disk = {
                    "main" = {
                      device = "/dev/disk/by-id/nvme-KINGSTON_SKC3000S_1024G_AA000000000000000013";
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
                                "dmask=0077"
                                "fmask=0077"
                                "nosuid"
                                "nodev"
                                "rw"
                              ];
                            };
                          };

                          luks = {
                            size = "100%";
                            content = {
                              type = "luks";
                              name = "lvm-crypted";
                              settings = {
                                allowDiscards = true;
                                crypttabExtraOpts = [
                                  "fido2-device=auto"
                                  "fido-pin=true"
                                  "tpm2-device=auto"
                                  "tpm2-pin=true"
                                  "tpm-pcrs=0+2+7"
                                  "token-timeout=10s"
                                ];
                              };

                              content = {
                                type = "lvm_pv";
                                vg = "pool";
                              };
                            };
                          };
                        };
                      };
                    };

                    lvm_vg = {
                      pool = {
                        type = "lvm_vg";
                        lvs = {
                          root = {
                            size = "100%";
                            content = {
                              type = "btrfs";

                              subvolumes = {
                                "/root" = {
                                  mountpoint = "/";
                                  mountOptions = [
                                    "compress=zstd"
                                    "noatime"
                                    "discard=async"
                                  ];
                                };

                                "/home" = {
                                  mountpoint = "/home";
                                  mountOptions = [
                                    "compress=zstd"
                                    "noatime"
                                    "discard=async"
                                  ];
                                };

                                "/nix" = {
                                  mountpoint = "/nix";
                                  mountOptions = [
                                    "compress=zstd"
                                    "noatime"
                                    "discard=async"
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
              };
            };
          };
        };
      };
    };
  };
}
