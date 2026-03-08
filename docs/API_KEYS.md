# API Keys 配置指南

**重要**：本文件只保留占位符和类别说明，不记录任何真实 Key、域名或账号信息。

---

## 🔑 需要配置的 Keys

### OpenClaw 配置（`~/.openclaw/openclaw.json`）

1. **模型提供商 A**
   - 类型：OpenAI 兼容接口
   - 占位符：`YOUR_PROVIDER_A_API_KEY_HERE`
   - 用途：主对话 / 协调

2. **模型提供商 B**
   - 类型：Anthropic 兼容接口
   - 占位符：`YOUR_PROVIDER_B_API_KEY_HERE`
   - 用途：备用模型 / 特殊任务

3. **模型提供商 C**
   - 类型：长上下文或专用模型接口
   - 占位符：`YOUR_PROVIDER_C_API_KEY_HERE`
   - 用途：长文本 / 专项处理

### Aider 配置（`~/.aider.conf.yml`）

1. **OpenAI 兼容网关**
   - 基础地址：`https://api.example.com/v1`
   - API Key：`YOUR_OPENAI_API_KEY_HERE`
   - 默认模型：`provider/default-model`

### 消息渠道

1. **Telegram Bot**
   - Bot Token：在平台后台创建并填写
   - 用途：Telegram 消息

2. **Feishu（飞书）**
   - App ID：`YOUR_APP_ID_HERE`
   - App Secret：`YOUR_APP_SECRET_HERE`
   - 用途：飞书消息

3. **其他企业 IM / Webhook**
   - Token：`YOUR_CHANNEL_TOKEN_HERE`
   - Callback Key：`YOUR_CALLBACK_AES_KEY_HERE`
   - 用途：内部通知 / 自动化消息

---

## 🔧 配置步骤

### 1. 复制模板

```bash
cp config/openclaw.json ~/.openclaw/openclaw.json
cp config/.aider.conf.yml ~/.aider.conf.yml
```

### 2. 填入真实 Keys

编辑 `~/.openclaw/openclaw.json`：

```json
{
  "models": {
    "providers": {
      "provider-a": {
        "apiKey": "YOUR_PROVIDER_A_API_KEY_HERE"
      },
      "provider-c": {
        "apiKey": "YOUR_PROVIDER_C_API_KEY_HERE"
      }
    }
  },
  "channels": {
    "telegram": {
      "botToken": "YOUR_BOT_TOKEN_HERE"
    },
    "feishu": {
      "appId": "YOUR_APP_ID_HERE",
      "appSecret": "YOUR_APP_SECRET_HERE"
    }
  }
}
```

### 3. 重启服务

```bash
systemctl --user restart openclaw-gateway.service
```

---

## ⚠️ 安全提示

1. **不要提交真实 Keys**
   - 使用 .gitignore 排除
   - 使用环境变量
   - 提交前执行 `scripts/backup.sh`

2. **定期更换 Keys**
   - 如果泄露，立即更换
   - 使用 API Key 管理

3. **权限控制**
   - 只给必要的权限
   - 定期检查使用情况

---

## 📝 环境变量方式（推荐）

```bash
# 在 ~/.bashrc 或 ~/.zshrc 中添加
export PROVIDER_A_API_KEY="xxx"
export PROVIDER_C_API_KEY="xxx"
export TELEGRAM_BOT_TOKEN="xxx"
export OPENAI_COMPAT_API_BASE="https://api.example.com/v1"
```

然后在 `openclaw.json` 中引用：

```json
{
  "apiKey": "${PROVIDER_A_API_KEY}"
}
```

---

**创建时间**：2026-03-04
**最近更新**：2026-03-08
