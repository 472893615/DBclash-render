# 基于轻量的Alpine镜像构建
FROM alpine:3.19

# 设置工作目录
WORKDIR /root

# 安装必要依赖+下载Clash二进制文件（适配AMD64架构，Render默认架构）
RUN apk update && apk add --no-cache wget unzip \
    && wget https://github.com/Dreamacro/clash/releases/download/v1.17.0/clash-linux-amd64-v1.17.0.gz \
    && gzip -d clash-linux-amd64-v1.17.0.gz \
    && mv clash-linux-amd64-v1.17.0 clash \
    && chmod +x clash \
    && rm -rf /var/cache/apk/*

# 复制本地配置文件到容器
COPY config.yaml /root/.config/clash/
COPY start.sh /root/

# 暴露Clash端口（需和config.yaml中一致）
EXPOSE 7890 7891 9090

# 启动脚本
CMD ["/bin/sh", "/root/start.sh"]