if ((!$+commands[rex])); then
    return 0
fi

local _rex_cache="$ZSH_CACHE_DIR/completions/_rex"
if [[ ! -s "$_rex_cache" || "$commands[rex]" -nt "$_rex_cache" ]]; then
    (
        tmp=$(mktemp "${_rex_cache:h}/.rex.XXXXXX") || exit 1
        trap 'rm -f -- "$tmp"' EXIT
        command rex completion zsh >|"$tmp" 2>/dev/null &&
            [[ -s "$tmp" ]] && mv -f -- "$tmp" "$_rex_cache"
    ) || true
fi

if [[ -s "$_rex_cache" ]]; then
    typeset -g -A _comps
    autoload -Uz _rex
    _comps[rex]=_rex
fi
