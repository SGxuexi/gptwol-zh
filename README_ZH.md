# GPTWOL 中文汉化版

> 基于 [Misterbabou/gptwol](https://github.com/Misterbabou/gptwol) 的汉化版本

## 🎯 项目特点
- 完整汉化界面，更适合中文用户使用
- 保留原版所有功能
- 支持Docker一键部署

## 🚀 快速开始

### Docker 运行
```bash
# 拉取镜像
docker pull yourname/gptwol-zh:latest

# 运行容器
docker run -d \
  --name gptwol-zh \
  -p 5000:5000 \
  -v /path/to/data:/app/db \
  yourname/gptwol-zh:latest
docker-compose 运行
version: '3.8'
services:
  gptwol-zh:
    image: yourname/gptwol-zh:latest
    container_name: gptwol-zh
    ports:
      - "5000:5000"
    volumes:
      - ./data/db:/app/db
    restart: unless-stopped
