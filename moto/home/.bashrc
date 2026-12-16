alias b="top -o PID,%CPU,%MEM,CMDLINE"
alias c="clear"
alias cd-="cd -"
alias cd..="cd .."
alias cd.="cd .."
alias ff="fastfetch --logo-type sixel --logo /storage/emulated/0/Documents/wall/mak.jpg"
alias g="lazygit"
alias l="eza -l --no-user --icons --group-directories-first"
alias ll="eza -la --icons --group-directories-first"
alias lt="eza --tree --icons --git-ignore"
mpv_flags="--vid=1 --vo=sixel --vf=fps=10 --profile=fast --framedrop=decoder+vo --hwdec=mediacodec-copy --vo-sixel-buffered=yes"
alias mpvv="mpv $mpv_flags"
alias od="objdump"
alias op="opencode"
alias pk="pkg info"
alias pki="pkg install"
alias pks="pkg search"
alias pku="pkg uninstall"
alias r="source ~/.bashrc"
alias rc="v ~/.bashrc"
alias t="tmux attach &> /dev/null || tmux"
alias tl="tldr"
alias uu="pkg update && pkg upgrade"
alias v="nvim"
alias w="w3m"
alias x="cd ~ && clear"
alias xx="exit"
alias yt="yt-dlp --format 'bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]'"
export LS_COLORS="$(vivid generate molokai)"
export PATH="$HOME/.cargo/bin:$HOME/dots/moto/bin:$PATH"
# ani-cli plays through the same mpv setup as the mpvv alias
export ANI_CLI_PLAYER="mpv"
export ANI_CLI_PLAYER_FLAGS="$mpv_flags"
export MANPAGER='nvim +Man!'
tmp="$PREFIX/tmp/"

d() {
  yazi --cwd-file="$tmp/cwd-file"
  cd -- "$(cat "$tmp/cwd-file")"
}

gd() {
  local gs="gdserve"
  if ! command -v "$gs" >/dev/null; then
    echo "gdserve: not on PATH (\$HOME/dots/moto/bin is in .bashrc PATH)"
    return 1
  fi
  "$gs" status || "$gs" start
}

hi() {
  echo "Hello 🤗"
}

gch() {
  git clone "git@github.com:Hellmakima/$1.git"
}

mk() {
  mkdir $1
  cd $1
}

source "$HOME/.config/bash/palette.sh"

source <(fzf --bash)
shopt -s nocasematch
bind 'set completion-ignore-case on'
PROMPT_COMMAND='history -a'
HISTCONTROL=
eval "$(zoxide init --cmd cd bash)"
printf '\e[5 q'
sshd

# --- cargo-apk2 (fake Android SDK built by ~/dev/androidx/tools/setup-sdk.sh) ---
export ANDROID_HOME="$HOME/Android/sdk"
export ANDROID_NDK_ROOT="$HOME/Android/sdk/ndk/21.4.7075529"
export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
