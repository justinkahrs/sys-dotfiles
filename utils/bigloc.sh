function bigloc() {
  local top_n="${1:-50}"

  # Easy to extend: add/remove extensions here (no leading dots)
  local extensions=(py ts tsx js jsx)

  # Directories to ignore
  local prune_dirs=(
    .git
    node_modules
    dist
    build
    target
    .venv
    venv
    .pytest_cache
    .mypy_cache
    .idea
    .vscode
    .next
    coverage
  )

  # Build -path expressions safely
  local prune_args=()
  local d
  for d in "${prune_dirs[@]}"; do
    prune_args+=( -path "./$d" -o )
  done
  prune_args=( "${prune_args[@]:0:-1}" )

  # Build extension match expression
  local name_args=()
  local ext
  for ext in "${extensions[@]}"; do
    name_args+=( -name "*.${ext}" -o )
  done
  name_args=( "${name_args[@]:0:-1}" )

  LC_ALL=C find . \
    \( "${prune_args[@]}" \) -prune -o \
    -type f \( "${name_args[@]}" \) -print0 \
  | xargs -0 -n 1 sh -c '
      f="$1"
      [ -r "$f" ] || exit 0
      c=$(wc -l < "$f" 2>/dev/null || echo 0)
      printf "%d\t%s\n" "$c" "$f"
    ' _ \
  | sort -nr \
  | head -n "$top_n" \
  | awk 'BEGIN{printf "%10s  %s\n","LINES","FILE"} {printf "%10d  %s\n",$1,$2}'
}
