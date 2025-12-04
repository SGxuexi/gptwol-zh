FROM misterbabou/gptwol:latest

# 复制汉化文件
COPY app /app

# 设置中文环境
ENV LANG=C.UTF-8
ENV LANGUAGE=zh_CN:zh
ENV TZ=Asia/Shanghai

EXPOSE 5000
