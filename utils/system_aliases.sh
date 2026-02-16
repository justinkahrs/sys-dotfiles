# System & Utility Aliases
alias c='clear'
alias ll='ls -la'
alias h='history'
# Get local and public IP addresses
function get_ip() {
    local local_ip=""
    if [[ "$(uname)" == "Darwin" ]]; then
        # macOS
        local_ip=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)
    else
        # Linux (Ubuntu, etc.)
        local_ip=$(hostname -I 2>/dev/null | awk '{print $1}')
        # Fallback if hostname -I is not available
        if [[ -z "$local_ip" ]]; then
            local_ip=$(ip -4 addr show 2>/dev/null | grep -v '127.0.0.1' | awk '/inet / {print $2}' | cut -d/ -f1 | head -n1)
        fi
    fi
    echo "Local: ${local_ip:-N/A} | Public: $(curl -s ifconfig.me 2>/dev/null || echo 'offline')"
}
alias ip='get_ip'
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
                GIT_TERMINAL_PROMPT=0 git push origin main
            fi
        ) &>/dev/null &
        disown 2>/dev/null
    fi
}
