{den, ...}: {
  den = {
    aspects = {
      "udev" = {
        nixos = {pkgs, ...}: {
          services = {
            udev = {
              packages = [
                pkgs.yubikey-personalization

                (
                  pkgs.writeTextFile {
                    name = "atk-f1-v2-rules";
                    destination = "/etc/udev/rules.d/70-atk-f1-v2.rules";
                    text = ''
                      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="11d9", ENV{ATK_F1_DEVICE}="1"
                      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="11e4", ENV{ATK_F1_DEVICE}="1"
                      ENV{ATK_F1_DEVICE}=="1", ATTRS{bInterfaceNumber}=="01", TAG+="uaccess"
                    '';
                  }
                )

                (
                  pkgs.writeTextFile {
                    name = "atk-z1-v2-rules";
                    destination = "/etc/udev/rules.d/70-atk-z1-v2.rules";
                    text = ''
                      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="11d9", ENV{ATK_Z1_DEVICE}="1"
                      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="1201", ENV{ATK_Z1_DEVICE}="1"
                      ENV{ATK_Z1_DEVICE}=="1", ATTRS{bInterfaceNumber}=="01", TAG+="uaccess"
                    '';
                  }
                )
                (
                  pkgs.writeTextFile {
                    name = "fgg-mad60he-rules";
                    destination = "/etc/udev/rules.d/70-fgg-mad60he.rules";
                    text = ''
                      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="1054", ENV{MAD60_DEVICE}="1"
                      ENV{MAD60_DEVICE}=="1", ATTRS{bInterfaceNumber}=="01", TAG+="uaccess"
                    '';
                  }
                )
              ];
            };
          };
        };
      };
    };
  };
}
