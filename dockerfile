FROM caddy:2-builder AS builder

RUN xcaddy build \
	--with github.com/caddy-dns/cloudflare \
	--with github.com/caddy-dns/alidns \
	# --with github.com/WeidiDeng/caddy-cloudflare-ip \
	--with github.com/tuzzmaniandevil/caddy-dynamic-clientip \
	--with github.com/lanrat/caddy-dynamic-remoteip \
	--with github.com/monobilisim/caddy-ip-list \
	--with github.com/mholt/caddy-ratelimit

FROM caddy:2

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
