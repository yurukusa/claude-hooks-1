COMMAND=$(cat | jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$COMMAND" ] && exit 0
echo "$COMMAND" | grep -qE '^\s*(echo|printf)\s' && exit 0
if echo "$COMMAND" | grep -qE '\brm\s+.*-rf\s+(/|~/?\s*$|\.\./)|git\s+reset\s+--hard|git\s+clean\s+-[a-zA-Z]*f'; then
    echo "BLOCKED: Destructive command" >&2
    exit 2
fi
exit 0
