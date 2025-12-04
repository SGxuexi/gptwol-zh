#!/bin/bash
# GPTWOL中文版初始化脚本

echo "=== GPTWOL中文版初始化 ==="
echo ""

# 检查Docker
if ! command -v docker &> /dev/null; then
    echo "错误：未找到Docker，请先安装Docker"
    exit 1
fi

# 创建数据目录
mkdir -p data/db
echo "✓ 创建数据目录: data/db"

# 构建镜像
echo "开始构建Docker镜像..."
docker build -t gptwol-zh .

if [ $? -eq 0 ]; then
    echo "✓ Docker镜像构建成功"
else
    echo "✗ Docker镜像构建失败"
    exit 1
fi

# 创建docker-compose覆盖文件（可选）
if [ ! -f docker-compose.override.yml ]; then
    cat > docker-compose.override.yml << 'OVERRIDE'
version: '3.8'
services:
  gptwol-zh:
    environment:
      - TZ=Asia/Shanghai
      # 取消注释以下行修改默认凭证
      # - USERNAME=myuser
      # - PASSWORD=mypass
OVERRIDE
    echo "✓ 创建docker-compose.override.yml"
fi

echo ""
echo "=== 初始化完成 ==="
echo ""
echo "启动命令："
echo "1. 使用docker-compose: docker-compose up -d"
echo "2. 使用Docker直接运行:"
echo "   docker run -d \\"
echo "     --name gptwol-zh \\"
echo "     -p 5000:5000 \\"
echo "     -v \$(pwd)/data/db:/app/db \\"
echo "     gptwol-zh"
echo ""
echo "访问地址：http://localhost:5000"
echo "默认用户：admin"
echo "默认密码：admin"
