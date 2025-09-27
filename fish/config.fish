# ~/.config/fish/config.fish

function fish_prompt -d "Write out the prompt"
    printf '%s@%s %s%s%s > ' $USER $hostname \
        (set_color $fish_color_cwd) (prompt_pwd) (set_color normal)
end

if status is-interactive
    set fish_greeting
end

# --- Initialisations ---
starship init fish | source

if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
end

# --- Exports équivalents à ton .zshrc ---
# Neovim
set -x PATH /opt/nvim-linux64/bin $PATH

# RVM et Ruby
set -x PATH $HOME/.rvm/bin $HOME/.rvm/gems/ruby-3.2.2/bin $HOME/.rvm/rubies/ruby-3.2.2/bin $PATH
set -x PATH (ruby -e 'print Gem.user_dir')/bin $PATH

# Homebrew (si installé)
if test -x /home/linuxbrew/.linuxbrew/bin/brew
    eval (/home/linuxbrew/.linuxbrew/bin/brew shellenv)
end

# Pyenv
if type -q pyenv
    pyenv init - | source
end

# Android SDK
set -x ANDROID_SDK_ROOT /opt/android-sdk
set -x PATH $PATH $ANDROID_SDK_ROOT/emulator $ANDROID_SDK_ROOT/platform-tools $ANDROID_SDK_ROOT/cmdline-tools/latest/bin

# Couleurs terminal
set -x TERM xterm-256color

# --- Alias unifiés ---
alias cl "clear; neofetch"
alias pamcan "pacman"
alias ls "eza --icons"
alias q "qs -c ii"
alias nv "nvim"
alias ff "firefox > /dev/null 2>&1 &"
alias intra "firefox https://intra.forge.epita.fr/ > /dev/null 2>&1 &"

# --- Lancer neofetch automatiquement ---
if status is-interactive
    neofetch
end

