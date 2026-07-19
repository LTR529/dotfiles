#!/bin/bash
set -euo pipefail

# 远程仓库SSH地址
DOT_REPO="git@github.com:LTR529/dotfiles.git"
DOT_DIR="$HOME/dotfiles"

# 1. 克隆/更新仓库
if [ ! -d "$DOT_DIR/.git" ]; then
    echo "正在克隆dotfiles仓库..."
    git clone "$DOT_REPO" "$DOT_DIR"
else
    echo "仓库已存在，拉取最新配置..."
    cd "$DOT_DIR"
    git pull origin master
fi
cd "$DOT_DIR"

# 2. 批量创建软链接
ln -sf ~/dotfiles/.bashrc ~/.bashrc
ln -sf ~/dotfiles/.tmux.conf ~/.tmux.conf

# 3. 加载shell配置
source ~/.bashrc
echo "✅ dotfiles自动部署完成！新开终端查看配置效果"
