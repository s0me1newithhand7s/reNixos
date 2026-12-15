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
              ];

              luks = {
                cryptoModules = [
                  "aes"
                  "xts"
                  "sha256"
                  "sha512"
                  "af_alg"
                  "algif_skcipher"
                  "cryptd"
                ];
              };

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
