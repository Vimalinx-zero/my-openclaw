# 手动推送指南

**用途**：为已脱敏模板仓库配置推送方式。

---

## 🚀 推送步骤

### 方法1：使用 Personal Access Token（推荐）

1. **创建 GitHub Token**
   - 访问：https://github.com/settings/tokens
   - 点击 "Generate new token (classic)"
   - 勾选 `repo` 权限
   - 复制生成的 token

2. **推送仓库**
```bash
cd /path/to/repo

# 使用 token 推送
git push https://YOUR_TOKEN@github.com/YOUR_USER/YOUR_REPO.git main
```

### 方法2：配置 SSH Key

1. **检查 SSH Key**
```bash
ls ~/.ssh/id_*.pub
```

2. **如果没有，创建新的 SSH Key**
```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

3. **添加到 GitHub**
   - 复制 `~/.ssh/id_ed25519.pub` 内容
   - 访问：https://github.com/settings/keys
   - 点击 "New SSH key"，粘贴内容

4. **推送**
```bash
cd /path/to/repo
git push -u origin main
```

### 方法3：使用 GitHub CLI

```bash
# 安装 GitHub CLI
sudo pacman -S github-cli

# 登录
gh auth login

# 推送
cd /path/to/repo
git push -u origin main
```

---

## 📊 当前状态

✅ **已完成的准备工作**：
- ✅ 配置模板已脱敏
- ✅ 工作流文档已替换为模板
- ✅ 敏感扫描脚本已更新
- ✅ 可本地重新提交

❌ **待完成**：
- ❌ 推送到 GitHub（需要认证）

**仓库位置**：`/path/to/repo`

---

## 📝 备份内容

**已备份文件**：
1. `config/openclaw.json` - OpenClaw 配置（脱敏）
2. `config/.aider.conf.yml` - Aider 配置（脱敏）
3. `workspace/WORKFLOW_V3.3.md` - 工作流文档模板
4. `workspace/AGENTS.md` - 代理配置模板
5. `workspace/USER.md` - 用户信息模板
6. `workspace/IDENTITY.md` - 身份模板
7. `workspace/SOUL.md` - 人格设定模板
8. `workspace/ERRORS.template.md` - 错误记录模板
9. `README.md` - 说明文档
10. `docs/API_KEYS.md` - 配置指南

**安全措施**：
- ✅ 所有 API Keys 已脱敏
- ✅ 使用占位符替换私有路径和服务地址
- ✅ 使用 .gitignore 排除本地记忆和错误记录
- ✅ 提交前执行敏感信息扫描

---

**创建时间**：2026-03-04
**最近更新**：2026-03-08
