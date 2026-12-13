{den, ...}: {
  den = {
    aspects = {
      "initrd" = {
        nixos = {
          boot = {
            initrd = {
              compressor = "zstd";
              compressorArgs = [
                "-22"
                "--ultra"
                "-T8"
              ];

              includeDefaultModules = false;
              verbose = false;

              kernelModules = [
                "dm_mod"
                "hid_generic"
                "tpm_crb"
                "tpm_tis"
                "usbhid"
              ];

              supportedFilesystems = {
                vfat = true;
                btrfs = true;
              };
            };
          };
        };
      };
    };
  };
}
