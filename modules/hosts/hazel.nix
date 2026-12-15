{den, ...}: {
  den = {
    hosts = {
      "hazel" = {
        system = "x86_64-linux";
        includes = with den.aspects; [
          dnsproxy
          hjem
          ntpd-rs
        ];
      };
    };
  };
}
