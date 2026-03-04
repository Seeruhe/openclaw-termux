# OpenClaw Termux 常见问题

## 安装问题

### "Permission denied"
```bash
chmod +x ~/start-openclaw.sh
```

### "Node version too old"
确保安装了 Node.js 18+:
```bash
node -v  # 应该显示 v18.x 或更高
pkg install nodejs-lts
```

### "python command not found"
```bash
pkg install python
```

### "Out of memory" 构建/安装时崩溃
Termux 内存限制，尝试:
```bash
export NODE_OPTIONS="--max-old-space-size=1024"
pnpm install
```

## 运行问题

### "Port 5203 already in use"
```bash
pkill -f "openclaw"
```

### Gateway 启动但无法访问
检查:
```bash
netstat -tlnp | grep 5203
```

### Telegram Bot 不响应
1. 检查 Bot Token 是否正确
2. 确认 `enabled: true`
3. 重启 Gateway

## Termux 保活

### 防止后台被杀
```bash
# 安装 Termux:Boot
pkg install termux-api

# 创建保活脚本
mkdir -p ~/.termux/boot
echo '#!/bin/bash' > ~/.termux/boot/keepalive.sh
echo 'termux-wake-lock' >> ~/.termux/boot/keepalive.sh
chmod +x ~/.termux/boot/keepalive.sh
```

### 自动启动 OpenClaw
```bash
echo '#!/bin/bash' > ~/.termux/boot/openclaw.sh
echo 'cd ~/openclaw && pnpm start &' >> ~/.termux/boot/openclaw.sh
chmod +x ~/.termux/boot/openclaw.sh
```

## 性能优化

### 减少 Skills 占用
```bash
# 只保留必要的 Skills
rm -rf ~/.openclaw/.agents/skills/*
```

### 使用更轻量的模型
```json
"models": {
  "default": "openai/gpt-4o-mini"
}
```

---

*More help: https://world.je*
