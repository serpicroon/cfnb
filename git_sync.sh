#!/bin/bash
# git_sync.sh
# 功能：将当前目录下的 ip.txt 文件强制推送到 GitHub 仓库（SSH 方式，复用本机凭据）
# 使用场景：配合 Cloudflare IP 优选工具，自动同步优选结果到远程仓库
#
# 说明：origin 已配置为 SSH 地址（git@github.com:serpicroon/cfnb.git），
#       无需 token，直接用本机 SSH key 认证。

# ==================== 切换到脚本所在目录 ====================
cd "$(dirname "$0")" || exit 1

branch="main"

# ==================== 拉取远程最新更新 ====================
git pull --rebase origin "$branch" 2>/dev/null || git pull origin "$branch"

# ==================== 暂存并提交 ip.txt ====================
git add ip.txt
if git diff --cached --quiet; then
    echo "ip.txt 无变化，跳过推送"
    exit 0
fi
commit_msg="Update ip.txt on $(date '+%Y-%m-%d %H:%M:%S')"
git commit -m "$commit_msg"

# ==================== 强制推送到 GitHub ====================
git push origin "$branch" --force

echo "✅ ip.txt 已推送到 GitHub"
