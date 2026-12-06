FROM public.ecr.aws/docker/library/caddy:builder AS builder
ARG HTTP_PROXY
ARG HTTPS_PROXY
RUN xcaddy build \
    --with github.com/caddy-dns/tencentcloud

FROM public.ecr.aws/docker/library/caddy:latest
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
