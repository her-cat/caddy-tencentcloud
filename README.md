# caddy-tencentcloud

带 `github.com/caddy-dns/tencentcloud` 和 `github.com/mholt/caddy-l4` 插件的 Caddy 镜像。

- `caddy-dns/tencentcloud`：通过腾讯云 DNSPod 完成 ACME DNS-01 验证。
- `mholt/caddy-l4`：四层（TCP/UDP）代理与路由，模块名 `layer4`，对应 Caddyfile 中的 `layer4` 应用。

本项目只负责构建镜像，不包含业务 Caddyfile、腾讯云凭据和证书数据。Dockerfile 沿用原有多阶段构建方式，使用 AWS Public ECR 上的官方 Caddy 镜像。
