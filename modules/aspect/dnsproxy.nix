{den, ...}: {
  den = {
    aspects = {
      "dnsproxy" = {
        nixos = {
          services = {
            dnsproxy = {
              enable = true;
              settings = {
                listen-addrs = [
                  "127.0.0.1"
                  "::1"
                ];

                listen-ports = [
                  5353
                ];

                http3 = true;
                cache = true;
                cache-size = 1048576;
                fastest-addr = true;
                dnssec = true;

                bootstrap = [
                  # Cloudflare DNS
                  "1.1.1.1"
                  "2606:4700:4700::1111"

                  # Google DNS
                  "8.8.8.8"
                  "2001:4860:4860::8888"

                  # Quad9 non-filtering
                  "9.9.9.10"
                  "2620:fe::10"
                ];

                upstream = [
                  # --- Cloudflare DNS ---
                  "https://1.1.1.1/dns-query?host=cloudflare-dns.com"
                  "https://1.0.0.1/dns-query?host=cloudflare-dns.com"
                  "https://[2606:4700:4700::1111]/dns-query?host=cloudflare-dns.com"
                  "https://[2606:4700:4700::1001]/dns-query?host=cloudflare-dns.com"

                  "tls://1.1.1.1#cloudflare-dns.com"
                  "tls://1.0.0.1#cloudflare-dns.com"
                  "tls://[2606:4700:4700::1111]:853#cloudflare-dns.com"
                  "tls://[2606:4700:4700::1001]:853#cloudflare-dns.com"

                  # --- Google DNS ---
                  "https://8.8.8.8/dns-query?host=dns.google"
                  "https://8.8.4.4/dns-query?host=dns.google"
                  "https://[2001:4860:4860::8888]/dns-query?host=dns.google"
                  "https://[2001:4860:4860::8844]/dns-query?host=dns.google"
                  "tls://8.8.8.8#dns.google"
                  "tls://8.8.4.4#dns.google"
                  "tls://[2001:4860:4860::8888]:853#dns.google"
                  "tls://[2001:4860:4860::8844]:853#dns.google"

                  # --- Quad9 Non-filtering ---
                  "https://9.9.9.10/dns-query?host=dns10.quad9.net"
                  "https://149.112.112.10/dns-query?host=dns10.quad9.net"
                  "https://[2620:fe::10]/dns-query?host=dns10.quad9.net"
                  "https://[2620:fe::fe:10]/dns-query?host=dns10.quad9.net"
                  "tls://9.9.9.10#dns10.quad9.net"
                  "tls://149.112.112.10#dns10.quad9.net"
                  "tls://[2620:fe::10]:853#dns10.quad9.net"
                  "tls://[2620:fe::fe:10]:853#dns10.quad9.net"

                  # --- AdGuard DNS Non-filtering ---
                  "https://94.140.14.140/dns-query?host=unfiltered.adguard-dns.com"
                  "https://94.140.14.141/dns-query?host=unfiltered.adguard-dns.com"
                  "https://[2a10:50c0::1:ff]/dns-query?host=unfiltered.adguard-dns.com"
                  "https://[2a10:50c0::2:ff]/dns-query?host=unfiltered.adguard-dns.com"
                  "tls://94.140.14.140#unfiltered.adguard-dns.com"
                  "tls://94.140.14.141#unfiltered.adguard-dns.com"
                  "tls://[2a10:50c0::1:ff]:853#unfiltered.adguard-dns.com"
                  "tls://[2a10:50c0::2:ff]:853#unfiltered.adguard-dns.com"
                ];
              };
            };
          };
        };
      };
    };
  };
}
