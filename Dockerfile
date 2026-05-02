# 使用官方轻量级 Python 3.10-slim 镜像
FROM python:3.10-slim

# 设置工作目录
WORKDIR /app

# 安装必要的系统级依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libxml2-dev \
    libxslt1-dev \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# 复制依赖文件并安装 Python 库依赖，清理缓存以减小镜像体积
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 将当前目录下的所有文件（包含测试需要的 .git）拷贝到容器中
COPY . .

# 容器启动时运行核心服务
CMD ["python", "bot_runner.py"]
