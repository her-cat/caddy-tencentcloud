# caddy-tencentcloud

带 `github.com/caddy-dns/tencentcloud` 插件的 Caddy 镜像，用于通过腾讯云 DNSPod 完成 ACME DNS-01 验证。

本项目只负责构建镜像，不包含业务 Caddyfile、腾讯云凭据和证书数据。Dockerfile 沿用原有多阶段构建方式，使用 AWS Public ECR 上的官方 Caddy 镜像及 `GOPROXY=https://goproxy.cn,direct`。
