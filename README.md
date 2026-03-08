# OpenClaw 配置模板仓库（已脱敏）

**仓库用途**：存放公开可分享的 OpenClaw 模板、工作流说明和安全占位符配置。

**更新时间**：2026-03-08

---

## 📁 目录结构

```
my-openclaw/
├── config/              # 配置文件
│   ├── openclaw.json    # OpenClaw 模板配置（已脱敏）
│   └── .aider.conf.yml  # Aider 模板配置（已脱敏）
├── workspace/           # 工作空间文件
│   ├── WORKFLOW_V3.3.md # 工作流文档
│   ├── AGENTS.md        # 代理配置
│   ├── USER.md          # 用户信息模板
│   ├── IDENTITY.md      # 身份模板
│   ├── SOUL.md          # 人格模板
│   └── ERRORS.template.md # 错误记录模板
├── scripts/             # 脚本文件
├── docs/                # 文档
└── README.md            # 本文件
```

---

## 🔑 API Keys 配置

**重要**：所有 Key、路径、站点地址、模型选择和账号标识都已替换为占位符。

### 配置步骤

1. **复制配置模板**
```bash
cp config/openclaw.json ~/.openclaw/openclaw.json
cp config/.aider.conf.yml ~/.aider.conf.yml
```

2. **替换占位符**
编辑 `~/.openclaw/openclaw.json` 和 `~/.aider.conf.yml`，替换以下占位符：
- `YOUR_API_KEY_HERE` → 真实的 API Key
- `YOUR_BOT_TOKEN_HERE` → 真实的 Bot Token
- `YOUR_APP_SECRET_HERE` → 真实的 App Secret
- `https://api.example.com/v1` → 真实的 API / 中转地址
- `/path/to/openclaw/workspace` → 真实的工作目录

3. **重启 OpenClaw Gateway**
```bash
systemctl --user restart openclaw-gateway.service
```

---

## 📊 配置说明

### 模型模板

| 提供商 | 模型 | 用途 | 状态 |
|--------|------|------|------|
| `provider-a` | `primary-model` | 主对话 / 协调 | ✅ 占位符 |
| `provider-b` | `secondary-model` | 备用模型 | ✅ 占位符 |
| `provider-c` | `long-context-model` | 长文本处理 | ✅ 占位符 |

### OpenAI 兼容网关模板

- **基础地址**：`https://api.example.com/v1`
- **默认模型**：`provider/default-model`
- **备用模型**：`provider/fallback-model`
- **说明**：请按自己的环境替换，不要把真实配置再次提交到仓库。

---

## 🛠️ 工作流版本

### 当前版本：v3.3

**架构**：三层代理（主代理 → 管理代理 → 执行代理）

**模型分配**：
- 主代理：`provider-a/primary-model`
- 管理代理：`provider-a/primary-model`
- 执行代理：`provider-b/coding-model`

**工具分配**：
- 执行代理：Codex CLI
- 管理代理：Aider（或同类检查工具）

**详细文档**：`workspace/WORKFLOW_V3.3.md`

---

## 📂 仓库结构

### ✅ 包含内容（抽象框架）
- `workspace/WORKFLOW_*.md` - 工作流框架
- `meta-templates/` - 元模板（方法论）
- `workspace/AGENTS.md` - 代理配置框架
- `workspace/USER.md` - 用户信息模板
- `workspace/IDENTITY.md` - 身份模板
- `workspace/SOUL.md` - 人格设定
- `workspace/SUBAGENT_RULES.md` - 子代理规则
- `workspace/ERRORS.template.md` - 错误记录模板

### ❌ 不包含内容（具体数据）
- `workspace/MEMORY.md` - 具体记忆（本地）
- `workspace/ERRORS.md` - 具体错误记录（本地）
- 具体项目模板（本地）
- 真实 API Keys、域名、用户 ID、机器人信息、绝对路径
- 私有项目名称、客户信息、服务器信息

## 🔒 数据分离原则

**GitHub 仓库** = 抽象框架 + 方法论  
**本地** = 具体数据 + 项目细节

这样可以：
1. ✅ 保护隐私（账号、路径、服务器、模型策略）
2. ✅ 保持通用性（框架可复用）
3. ✅ 便于分享（不暴露具体项目）

## 📝 更新历史

### 2026-03-08 - 全仓脱敏
- ✅ 清理个人信息和私有项目痕迹
- ✅ 替换模型、网关、账号、路径占位符
- ✅ 将错误记录改为模板文件
- ✅ 更新脚本，默认只做安全检查与提交

---

## ⚠️ 安全提示

1. **不要提交真实 API Keys**
   - 使用环境变量
   - 使用占位符替换
   - 提交前运行 `scripts/backup.sh` 做敏感信息扫描

2. **定期备份**
   - 每次重大配置变更后提交
   - 使用 Git 提交记录追踪变更

3. **隐私保护**
   - 脱敏处理敏感信息
   - 使用 .gitignore 排除敏感文件

---

## 🚀 使用方法

### 恢复配置

```bash
# 1. 克隆仓库
git clone https://github.com/YOUR_USER/YOUR_REPO.git
cd YOUR_REPO

# 2. 复制配置文件
cp config/openclaw.json ~/.openclaw/
cp config/.aider.conf.yml ~/.aider.conf.yml

# 3. 编辑配置，填入真实值
nano ~/.openclaw/openclaw.json

# 4. 重启服务
systemctl --user restart openclaw-gateway.service
```

### 更新备份

```bash
# 1. 进入仓库
cd /path/to/repo

# 2. 运行安全检查并提交
./scripts/backup.sh
```

---

**类型**：公开模板仓库
**创建时间**：2026-03-04
**最后更新**：2026-03-08
