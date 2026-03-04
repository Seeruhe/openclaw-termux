#!/bin/bash
#
# OpenClaw Termux 一键安装脚本
# Author: world.je
#

set -e

echo "🚀 OpenClaw Termux Installer"
echo "   Powered by world.je"
echo ""

# 检查是否在 Termux 中
if [ ! -d "/data/data/com.termux" ]; then
  echo "❌ 此脚本仅适用于 Termux 环境"
  exit 1
fi

# 1. 更新包管理器
echo "📦 更新包管理器..."
pkg update -y && pkg upgrade -y

# 2. 安装依赖
echo "📦 安装依赖..."
pkg install nodejs git python build-essential binutils -y

# 3. 安装 pnpm
echo "📦 安装 pnpm..."
npm install -g pnpm

# 4. 克隆 OpenClaw
echo "📥 克隆 OpenClaw..."
if [ -d "$HOME/openclaw" ]; then
  echo "⚠️  ~/openclaw 已存在，跳过克隆"
else
  git clone https://github.com/openclaw/openclaw.git ~/openclaw
fi

# 5. 安装依赖
echo "📦 安装 npm 依赖..."
cd ~/openclaw
pnpm install

# 6. 构建
echo "🔨 构建 OpenClaw..."
pnpm build

# 7. 创建配置目录
echo "⚙️  创建配置..."
mkdir -p ~/.openclaw

if [ ! -f ~/.openclaw/openclaw.json ]; then
  cat > ~/.openclaw/openclaw.json << 'EOF'
{
  "version": "1.0.0",
  "gateway": {
    "port": 5203,
    "host": "127.0.0.1"
  },
  "channels": {},
  "models": {
    "default": "openai/gpt-4o-mini"
  }
}
EOF
  echo "✅ 创建默认配置 ~/.openclaw/openclaw.json"
fi

# 8. 创建启动脚本
cat > ~/start-openclaw.sh << 'EOF'
#!/bin/bash
cd ~/openclaw
pnpm start
EOF
chmod +x ~/start-openclaw.sh

# 完成
echo ""
echo "✅ 安装完成！"
echo ""
echo "启动命令:"
echo "  ~/start-openclaw.sh"
echo ""
echo "或手动启动:"
echo "  cd ~/openclaw && pnpm start"
echo ""
echo "配置文件: ~/.openclaw/openclaw.json"
echo "Web UI: http://localhost:5203"
echo ""
echo "Need help? https://world.je"
