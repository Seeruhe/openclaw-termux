# OpenClaw Termux 部署指南

<div align="center">

**🚀 在 Android Termux 上运行 OpenClaw**

*By [world.je](https://world.je)*

</div>

---

## 一键安装

```bash
# 在 Termux 中执行
curl -fsSL https://raw.githubusercontent.com/Seeruhe/openclaw-termux/main/scripts/install.sh | bash
```

## 手动安装

### 1. 安装 Termux

从 [F-Droid](https://f-droid.org/packages/com.termux/) 下载（不要用 Play Store 版本）

### 2. 安装依赖

```bash
pkg update && pkg upgrade -y
pkg install nodejs git python build-essential -y
```

### 3. 克隆 OpenClaw

```bash
git clone https://github.com/openclaw/openclaw.git ~/openclaw
cd ~/openclaw
pnpm install
pnpm build
```

### 4. 配置

```bash
mkdir -p ~/.openclaw
cp ~/openclaw-termux/config/openclaw.json.example ~/.openclaw/openclaw.json
# 编辑配置，填入你的 API Key
```

### 5. 启动

```bash
cd ~/openclaw
pnpm start
```

---

## 配置模板

参考 `config/openclaw.json.example`

## 常见问题

参考 `docs/faq.md`

---

*Made with ❤️ by [world.je](https://world.je)*
