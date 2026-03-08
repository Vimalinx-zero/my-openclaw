#!/usr/bin/env bash
# 脱敏模板仓库检查与提交脚本

set -euo pipefail

REPO_DIR="${BACKUP_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
TIMESTAMP="$(date +"%Y-%m-%d %H:%M")"

echo "🧼 OpenClaw 脱敏模板检查"
echo "========================"
echo

if [[ ! -d "$REPO_DIR/.git" ]]; then
  echo "❌ 错误：仓库不存在：$REPO_DIR"
  exit 1
fi

cd "$REPO_DIR"

echo "🔍 扫描疑似敏感信息..."

PATTERN='(sk-[A-Za-z0-9_-]{10,}|gho_[A-Za-z0-9_]{10,}|ghp_[A-Za-z0-9_]{10,}|github_pat_[A-Za-z0-9_]+|https?://[0-9]{1,3}(\.[0-9]{1,3}){3}(:[0-9]+)?|/home/[A-Za-z0-9._-]+|cli_[a-z0-9]{8,})'

if rg -n --hidden -S -g '!/.git' -g '!scripts/backup.sh' -e "$PATTERN" .; then
  echo
  echo "❌ 发现疑似敏感信息，请先处理后再提交。"
  exit 1
fi

echo "✅ 未发现命中的高风险模式"

if git diff --quiet && git diff --cached --quiet; then
  echo "ℹ️ 没有变更需要提交"
  exit 0
fi

echo
echo "📋 当前变更："
git status --short
echo

git add -A

if git diff --cached --quiet; then
  echo "ℹ️ 暂无可提交内容"
  exit 0
fi

git commit -m "chore: refresh sanitized templates ($TIMESTAMP)"

echo
echo "✅ 已创建本地提交"
echo "💡 如需推送，请先确认远端地址与认证方式已安全配置"
