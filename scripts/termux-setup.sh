#!/bin/bash
#
# Termux 环境配置脚本
# Author: world.je
#

echo "⚙️  配置 Termux 环境..."

# 1. 配置存储访问
echo "📂 请求存储权限..."
termux-setup-storage

# 2. 安装常用工具
echo "📦 安装常用工具..."
pkg install -y curl wget nano vim htop

# 3. 配置 shell
echo "🔧 配置 shell..."
if [ ! -f ~/.bashrc ]; then
  cat > ~/.bashrc << 'EOF'
# OpenClaw aliases
alias ocl='cd ~/openclaw'
alias ocl-start='cd ~/openclaw && pnpm start'
alias ocl-stop='pkill -f openclaw'
alias ocl-log='tail -f /tmp/openclaw.log'

# Better ls
alias ll='ls -la'
alias la='ls -A'

# Better grep
alias grep='grep --color=auto'

# PATH
export PATH=$PATH:~/bin
EOF
  echo "✅ 创建 ~/.bashrc"
fi

# 4. 创建 bin 目录
mkdir -p ~/bin

# 5. 配置 git
echo "🔧 配置 git..."
git config --global user.email "user@termux"
git config --global user.name "Termux User"

# 6. 安装 pm2（可选，用于进程管理）
echo "📦 安装 pm2..."
npm install -g pm2

# 7. 创建 OpenClaw systemd-like 服务
cat > ~/bin/ocl-service << 'EOF'
#!/bin/bash
case "$1" in
  start)
    cd ~/openclaw
    pm2 start "pnpm start" --name openclaw
    ;;
  stop)
    pm2 stop openclaw
    ;;
  restart)
    pm2 restart openclaw
    ;;
  status)
    pm2 status
    ;;
  logs)
    pm2 logs openclaw
    ;;
  *)
    echo "Usage: ocl-service {start|stop|restart|status|logs}"
    ;;
esac
EOF
chmod +x ~/bin/ocl-service

echo ""
echo "✅ Termux 环境配置完成！"
echo ""
echo "新命令:"
echo "  ocl           - 进入 openclaw 目录"
echo "  ocl-start     - 启动 OpenClaw"
echo "  ocl-stop      - 停止 OpenClaw"
echo "  ocl-service   - 进程管理 (start/stop/restart/status/logs)"
echo ""
echo "重启 Termux 使配置生效"
