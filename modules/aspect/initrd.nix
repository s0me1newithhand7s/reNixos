{den, ...}: {
  den = {
    aspects = {
      "initrd" = {
        nixos = {
          host,
          lib,
          ...
        }: {
          boot = {
            initrd = {
              compressor = "zstd";
              compressorArgs = [
                "-22"
                "--ultra"
                "-T8"
              ];

              includeDefaultModules = false;

              kernelModules =
                [
                  "dm_mod"
                  "dm_crypt"
                  "aesni_intel"
                  "tpm_crb"
                  "tpm_tis"
                ]
                ++ lib.optional (
                  (
                    host.desktop or false
                  )
                  == true
                ) "hid_generic";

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
