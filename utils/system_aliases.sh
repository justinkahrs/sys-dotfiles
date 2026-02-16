# System & Utility Aliases
alias c='clear'
alias ll='ls -la'
alias h='history'
alias ip='echo "Local: $(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1) | Public: $(curl -s ifconfig.me)"'
alias freespace="ncdu"

# Function to update the current repo silently
function update_dotfiles() {
    local repo_dir="$1"
    if [[ -d "$repo_dir/.git" ]]; then
        (
            cd "$repo_dir" || exit 0
            git pull --rebase --autostash origin main 2>/dev/null
            if [[ -n $(git status --porcelain) ]]; then
                git add .
                git commit -m "Auto-commit: Updates from $(hostname -s) $(date)"
                git push origin main
            fi
        ) &>/dev/null &
        disown 2>/dev/null
    fi
}
