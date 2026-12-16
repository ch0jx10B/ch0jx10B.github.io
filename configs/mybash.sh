# 保存为 ~/local/mybash.sh，在交互式 ~/.bashrc 中用 source 加载。
case ":$PATH:" in
    *":$HOME/local/tools:"*) ;;
    *) export PATH="$PATH:$HOME/local/tools" ;;
esac
export YAZI_TMP_DIR="$HOME/local/tmp"

alias ls='eza --icons --group-directories-first'
alias ll='eza --long --all --header --icons --classify=always --group-directories-first --time-style=long-iso'
alias b='cd ../'
alias duh='dust -d 1'
alias freeh='free -h'
alias mkdh='mkdir -p'
alias cph='cp -rv'

unalias which 2>/dev/null || true
which () { type -a "$@"; }
where () { type -a "$@"; }

zz () {
    local tmp_dir="${YAZI_TMP_DIR:-/tmp}" tmp cwd
    mkdir -p -- "$tmp_dir" || return
    tmp="$(mktemp -p "$tmp_dir" 'yazi-cwd.XXXXXX')" || return
    TMPDIR="$tmp_dir" yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp" || true
    rm -f -- "$tmp"
    if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
        builtin cd -- "$cwd"
    fi
}
