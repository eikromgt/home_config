set -x VISUAL helix
set -x EDITOR helix
set -x BROWSER chromium
set -x GOPATH $HOME/.local/share/go

if test -d "$HOME/.local/bin"
    fish_add_path "$HOME/.local/bin"
end

if test -d "$HOME/.cargo/bin"
    fish_add_path "$HOME/.cargo/bin"
end

if test -d "$GOPATH/bin"
    fish_add_path "$GOPATH/bin"
end

if test -d "$HOME/.cache/.bun/bin"
    fish_add_path "$HOME/.cache/.bun/bin"
end

direnv hook fish | source

alias lg lazygit
alias cssh 'TERM=xterm-256color ct autossh -M 0 -t'

function y
    set tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"
    if read -z cwd <"$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
end

if status is-login; and status is-interactive
    if not set -q SSH_CONNECTION; and not set -q WAYLAND_DISPLAY; and not set -q UMBRIEL_SOCKET; and not set -q DISPLAY
        exec start-umbriel >/dev/null
    end
end
