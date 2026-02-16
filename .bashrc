# .bashrc - Sys-admin configuration
# Shared across many machines
# Setup One-liner:
# git clone https://github.com/justinkahrs/sys-dotfiles.git ~/.sys-dotfiles && ln -sf ~/.sys-dotfiles/.bashrc ~/.bashrc && source ~/.bashrc
#
# Recovery One-liner (Blow away and fix):
# rm -rf ~/.sys-dotfiles && git clone https://github.com/justinkahrs/sys-dotfiles.git ~/.sys-dotfiles && ln -sf ~/.sys-dotfiles/.bashrc ~/.bashrc && source ~/.bashrc

# =======================
# Environment Variables
# =======================
export EDITOR="vim"
export PATH=$HOME/.local/bin:$PATH

# =======================
# Utility Function Loader
# =======================
# This loads all .sh files in the utils directory
# We use a path relative to the repo to make it portable
# This resolves symlinks to find the actual repo directory
SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
    DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
    SOURCE="$(readlink "$SOURCE")"
    [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE"
done
REPO_DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"

if [ -d "$REPO_DIR/utils" ]; then
    for util_file in "$REPO_DIR/utils"/*.sh; do
        [ -f "$util_file" ] && . "$util_file"
    done
fi

# =======================
# Auto-Update Capabilities
# =======================
# This function is defined in utils/system_aliases.sh
# We call it to keep the repo in sync across machines
if declare -f update_dotfiles > /dev/null; then
    update_dotfiles "$REPO_DIR"
fi

# =======================
# Prompt Customization
# =======================
# A simple, informative prompt for sys-admin work
PS1='[\u@\h \W]\$ '

# Load bash completion if available
if [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
fi
