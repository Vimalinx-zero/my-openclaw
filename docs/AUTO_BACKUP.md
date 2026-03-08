# 脱敏模板自动检查与提交

**目的**：在提交前扫描敏感信息，确保公开仓库只保留模板内容。

---

## 🔄 方案选择

### 方案1：Cron 定时检查（推荐）

**优点**：
- ✅ 简单可靠
- ✅ 资源占用低
- ✅ 可控频率

**缺点**：
- ⚠️ 不是实时触发

**配置步骤**：

```bash
# 1. 编辑 crontab
crontab -e

# 2. 添加以下行（每小时检查一次）
0 * * * * /path/to/repo/scripts/backup.sh >> /tmp/openclaw-template-check.log 2>&1

# 3. 或者每 30 分钟检查一次
*/30 * * * * /path/to/repo/scripts/backup.sh >> /tmp/openclaw-template-check.log 2>&1

# 4. 或者每天备份一次（推荐）
0 2 * * * /path/to/repo/scripts/backup.sh >> /tmp/openclaw-template-check.log 2>&1
```

---

### 方案2：inotify 监听文件变化（高级）

**优点**：
- ✅ 真正的实时
- ✅ 只在有变化时备份

**缺点**：
- ⚠️ 需要 inotify-tools
- ⚠️ 资源占用略高

**配置步骤**：

```bash
# 1. 安装 inotify-tools
sudo pacman -S inotify-tools

# 2. 创建监控脚本
cat > ~/bin/watch-backup.sh << 'EOF'
#!/bin/bash
WATCH_DIR="$HOME/.openclaw"
BACKUP_SCRIPT="/path/to/repo/scripts/backup.sh"

inotifywait -m -r -e modify,create,delete "$WATCH_DIR" |
while read path action file; do
    echo "检测到变化：$path$file ($action)"
    sleep 60  # 等待1分钟，避免频繁触发
    "$BACKUP_SCRIPT"
done
EOF

chmod +x ~/bin/watch-backup.sh

# 3. 创建 systemd 服务
cat > ~/.config/systemd/user/openclaw-template-check.service << 'EOF'
[Unit]
Description=OpenClaw 模板安全检查服务
After=network.target

[Service]
Type=simple
ExecStart=%h/bin/watch-backup.sh
Restart=always

[Install]
WantedBy=default.target
EOF

# 4. 启动服务
systemctl --user daemon-reload
systemctl --user enable openclaw-template-check.service
systemctl --user start openclaw-template-check.service
```

---

### 方案3：Git Hook（开发级）

**优点**：
- ✅ 精确控制
- ✅ 集成到工作流

**缺点**：
- ⚠️ 需要手动触发
- ⚠️ 复杂度高

**配置步骤**：

```bash
# 1. 创建 post-commit hook
cat > /path/to/source-repo/.git/hooks/post-commit << 'EOF'
#!/bin/bash
# 每次提交后自动检查模板仓库
cd /path/to/repo
./scripts/backup.sh
EOF

chmod +x /path/to/source-repo/.git/hooks/post-commit
```

---

## 📊 推荐配置

**根据使用频率选择**：

| 使用场景 | 推荐方案 | 频率 |
|---------|---------|------|
| **轻度使用** | Cron | 每天一次 |
| **中度使用** | Cron | 每 6 小时 |
| **重度使用** | Cron | 每小时 |
| **关键系统** | inotify | 实时 |

---

## 🚀 快速开始（推荐）

**1. 配置 Git 认证**（必须先做！）

```bash
# 方法1：使用 Personal Access Token
cd /path/to/repo
git remote set-url origin https://YOUR_TOKEN@github.com/YOUR_USER/YOUR_REPO.git

# 方法2：使用 SSH
git remote set-url origin git@github.com:YOUR_USER/YOUR_REPO.git
```

**2. 测试备份脚本**

```bash
# 手动测试
/path/to/repo/scripts/backup.sh
```

**3. 配置自动备份**

```bash
# 编辑 crontab
crontab -e

# 添加（每 6 小时备份一次）
0 */6 * * * /path/to/repo/scripts/backup.sh >> /tmp/openclaw-template-check.log 2>&1
```

**4. 验证**

```bash
# 查看日志
tail -f /tmp/openclaw-template-check.log

# 查看 GitHub 仓库
# https://github.com/YOUR_USER/YOUR_REPO
```

---

## ⚠️ 注意事项

1. **Git 认证失败**
   - 确保 Token 或 SSH Key 已配置
   - 查看 PUSH_GUIDE.md 获取帮助

2. **频繁备份**
   - 不要设置太高频率（避免触发 GitHub 限制）
   - 推荐：每 6 小时或每天

3. **敏感信息检查失败**
   - 根据输出修正占位符或删除真实值
   - 确认 `rg` 扫描不再命中后再提交

4. **冲突处理**
   - 如果远程有更新，需要先 pull
   - 提交前先 review 变更，再决定是否 push

---

**创建时间**：2026-03-04
**最近更新**：2026-03-08
