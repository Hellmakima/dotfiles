# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# --- Termux env ported from ~/.bashrc ---
export PATH="$HOME/.cargo/bin:$HOME/dots/moto/bin:$PATH"
export ANDROID_HOME="$HOME/Android/sdk"
export ANDROID_NDK_ROOT="$ANDROID_HOME/ndk/21.4.7075529"
export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
export ANI_CLI_PLAYER="mpv"
mpv_flags="--vid=1 --vo=sixel --vf=fps=10 --profile=fast --framedrop=decoder+vo --hwdec=mediacodec-copy --vo-sixel-buffered=yes"
export ANI_CLI_PLAYER_FLAGS="$mpv_flags"
tmp="$PREFIX/tmp/"
# vivid palette (cached to avoid spawning vivid on every shell; regen if missing or stale)
if [[ ! -s "$HOME/.cache/zsh/ls_colors" || ~/.vivid -nt "$HOME/.cache/zsh/ls_colors" ]]; then
  mkdir -p "$HOME/.cache/zsh"
  vivid generate molokai >| "$HOME/.cache/zsh/ls_colors"
fi
export LS_COLORS="$(<"$HOME/.cache/zsh/ls_colors")"

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# Prompt mirrors starship.toml natively (see bottom); OMZ theme disabled.
ZSH_THEME=""

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Oh My Zsh loader removed; plugins sourced directly below.

# --- Shell & completion options (formerly OMZ lib/*.zsh) ---
zmodload zsh/complist
autoload -Uz colors compinit
colors
setopt prompt_subst
setopt correct            # replaces ENABLE_CORRECTION=true (ai alias uses nocorrect)
setopt interactivecomments multios long_list_jobs
setopt auto_cd auto_pushd pushd_ignore_dups pushdminus
export PAGER="${PAGER:-less}" LESS="${LESS:--R}"

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history
alias history='fc -l 1'

# Directory stack shortcuts
alias -g ...='../..'
alias -g ....='../../..'
alias -- -='cd -'
alias 1='cd -1' 2='cd -2' 3='cd -3' 4='cd -4' 5='cd -5' 6='cd -6' 7='cd -7' 8='cd -8' 9='cd -9'
alias md='mkdir -p' rd=rmdir la='ls -lAh'

# Completion styles
unsetopt menu_complete
setopt auto_menu complete_in_word always_to_end
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]-_}={[:upper:][:lower:]_-}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$HOME/.cache/zsh/completions"
autoload -U +X bashcompinit && bashcompinit

# Keybindings (vi-mode plugin defines its own zle-line-init/finish with smkx/rmkx)
autoload -U up-line-or-beginning-search down-line-or-beginning-search edit-command-line
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
zle -N edit-command-line
bindkey -M viins '^[[A' up-line-or-beginning-search
bindkey -M vicmd '^[[A' up-line-or-beginning-search
bindkey -M viins '^[[B' down-line-or-beginning-search
bindkey -M vicmd '^[[B' down-line-or-beginning-search
[[ -n ${terminfo[khome]} ]] && bindkey -M viins "${terminfo[khome]}" beginning-of-line
[[ -n ${terminfo[kend]} ]] && bindkey -M viins "${terminfo[kend]}" end-of-line
[[ -n ${terminfo[kdch1]} ]] && bindkey -M viins "${terminfo[kdch1]}" delete-char
[[ -n ${terminfo[kpp]} ]] && bindkey -M viins "${terminfo[kpp]}" up-line-or-history
[[ -n ${terminfo[knp]} ]] && bindkey -M viins "${terminfo[knp]}" down-line-or-history
[[ -n ${terminfo[kcbt]} ]] && bindkey -M viins "${terminfo[kcbt]}" reverse-menu-complete
for _km in viins emacs; do
  bindkey -M $_km '^[[1;5C' forward-word
  bindkey -M $_km '^[[1;5D' backward-word
  bindkey -M $_km '^[[5C' forward-word
  bindkey -M $_km '^[[5D' backward-word
  bindkey -M $_km '^[[3;5~' kill-word
done
unset _km
bindkey ' ' magic-space
bindkey '^X^E' edit-command-line

# Auto-quote URLs / preserve bracketed paste
for d in $fpath; do
  if [[ -e "$d/url-quote-magic" ]]; then
    autoload -Uz bracketed-paste-magic url-quote-magic
    zle -N bracketed-paste bracketed-paste-magic
    zle -N self-insert url-quote-magic
    break
  fi
done

# Termux clipboard integration used by vi-mode yank/put
function clipcopy() { cat "${1:-/dev/stdin}" | termux-clipboard-set; }
function clippaste() { termux-clipboard-get; }

# Completion init before plugins (-C skips security audit; rebuild dump explicitly when adding completions)
fpath=("$ZSH/plugins/extract" $fpath)
compinit -C -i -d "$HOME/.zcompdump-${HOST%%.*}-${ZSH_VERSION}"

# --- Plugins (in the order OMZ used to load them) ---
VI_MODE_SET_CURSOR=true   # block cursor in normal mode, bar in insert
MODE_INDICATOR="%F{yellow}-- NORMAL --%f"

source "$ZSH/plugins/vi-mode/vi-mode.plugin.zsh"
source "$ZSH/plugins/extract/extract.plugin.zsh"
source "$ZSH/plugins/colored-man-pages/colored-man-pages.plugin.zsh"
source "$ZSH/plugins/history-substring-search/history-substring-search.plugin.zsh"
source "$ZSH/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
source "$ZSH/custom/plugins/transient-prompt/transient-prompt.plugin.zsh"
source "$ZSH/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"  # must stay last

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
export EDITOR="nvim"
export VISUAL="nvim"

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# nvim for man pages
export MANPAGER='nvim +Man!'

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes.
alias ai="nocorrect ai"
alias b="top -o PID,%CPU,%MEM,CMDLINE"
alias c="clear"
alias ff="fastfetch"
alias files="cd /storage/emulated/0/Documents/files/"
alias g="lazygit"
alias l="eza -l --icons --git --no-user --group-directories-first"
alias ll="eza -la --icons --git --group-directories-first"
alias lt="eza --tree --icons --git-ignore"
alias mpvv="mpv $mpv_flags"
alias od="objdump"
alias op="opencode"
alias pk="pkg info"
alias pki="pkg install"
alias pks="pkg search"
alias pku="pkg uninstall"
alias r="source ~/.zshrc"
alias rc="v ~/.zshrc"
alias seed="v ~/seed"
alias t="tmux attach &> /dev/null || tmux"
alias tl="tldr"
alias uu="pkg update && pkg upgrade"
alias v="nvim"
alias w="w3m"
alias x="cd ~ && clear"
alias xx="exit"
alias yt="yt-dlp --format 'bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]'"

d() {
  yazi --cwd-file="$tmp/cwd-file"
  cd -- "$(cat "$tmp/cwd-file")"
}

unalias gd 2>/dev/null   # make sure `gd` is the function below, not an alias
gd() {
  local gs="gdserve"
  if ! command -v "$gs" >/dev/null; then
    echo "gdserve: not on PATH (\$HOME/dots/moto/bin)"
    return 1
  fi
  "$gs" status || "$gs" start
}

hi() {
  echo "Hello 🤗"
}

mk() {
  mkdir $1
  cd $1
}

# Shell options
setopt autocd
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]-_}={[:upper:][:lower:]_-}'

# zsh-native integrations (cached init scripts; auto-regenerated if missing)
[[ -s "$HOME/.cache/zsh/zoxide.zsh" ]] || zoxide init --cmd cd zsh >| "$HOME/.cache/zsh/zoxide.zsh"
source "$HOME/.cache/zsh/zoxide.zsh"
[[ -s "$HOME/.cache/zsh/fzf.zsh" ]] || fzf --zsh >| "$HOME/.cache/zsh/fzf.zsh"
source "$HOME/.cache/zsh/fzf.zsh" 2>/dev/null   # suppress fzf's harmless zsh 5.9.3 "can't change option: zle" warning

# Ctrl-P command palette, zsh port of ~/.config/bash/palette.sh
__command_palette() {
  emulate -L zsh
  local cur=${BUFFER[1,CURSOR]}
  cur=${cur##*[^[:alnum:]_./-]}
  local cmd
  cmd=$(
    {
      compgen -ac 2>/dev/null
      fc -ln -500 2>/dev/null | sed 's/^[[:space:]]*//'
    } |
      sort -u |
      rg -v '^(_|[.]|termai$)' |
      fzf --height 60% --border --layout=reverse \
        --prompt='Run> ' --query="$cur"
  ) || return 0
  BUFFER="${BUFFER[1,$((CURSOR - ${#cur}))]}${cmd}${BUFFER[$((CURSOR + 1)),-1]}"
  CURSOR=$((CURSOR - ${#cur} + ${#cmd}))
}
zle -N __command_palette
bindkey '^@' __command_palette   # Ctrl-Space (^P left as history-up)

printf '\e[5 q'

# --- prompt ---
# Native zsh mirror of ~/.config/starship.toml (starship binary is not installed).
# Glyphs use \u escapes so this file stays ASCII.

__starship_git() {
  emulate -L zsh
  local data branch ahead=0 behind=0 xy line out='' has_status=0
  local untracked=0 conflicted=0 modified=0 staged=0 deleted=0 renamed=0
  local -a lines
  data=$(command git status --porcelain=v1 -b 2>/dev/null) || return 0
  [[ -n $data ]] || return 0
  lines=(${(f)data})

  if [[ ${lines[1]} == '## '* ]]; then
    branch=${lines[1]#\#\# }
    branch=${branch%%...*}
    branch=${branch%% *}
    [[ $branch == HEAD ]] && branch=${${lines[1]##* }//[()]/}
    if [[ ${lines[1]} == *'ahead '* ]]; then
      ahead=${${lines[1]##*ahead }%%[,\]]*}
      ahead=${ahead//[^0-9]/}
    fi
    if [[ ${lines[1]} == *'behind '* ]]; then
      behind=${${lines[1]##*behind }%%[,\]]*}
      behind=${behind//[^0-9]/}
    fi
  fi

  [[ -n $branch ]] && out+=$'%{\e[3m%}%F{cyan}'"$branch"$'%f%{\e[0m%} '

  for line in "${lines[@]:1}"; do
    xy=${line[1,2]}
    case $xy in
      '??') untracked=1 ;;
      'UU'|'AA'|'DD'|'DU'|'UD'|'AU'|'UA') conflicted=1 ;;
    esac
    [[ ${xy[1]} == [MADRC] ]] && staged=1
    [[ ${xy[2]} == [MD] ]] && modified=1
    [[ ${xy[1]} == 'R' ]] && renamed=1
    [[ ${xy[1]} == 'D' || (${xy[1]} != 'D' && ${xy[2]} == 'D') ]] && deleted=1
  done

  (( untracked )) && { out+=$'%F{cyan}?%f'; has_status=1; }
  (( conflicted )) && { out+=$'%F{cyan}\uebab%f'; has_status=1; }
  (( modified )) && { out+=$'%F{cyan}\uea71%f'; has_status=1; }
  (( staged )) && { out+=$'%F{cyan}+%f'; has_status=1; }
  (( renamed )) && { out+=$'%F{cyan}r%f'; has_status=1; }
  (( deleted )) && { out+=$'%F{cyan}d%f'; has_status=1; }

  if (( ahead && behind )); then
    out+=$'%F{cyan}\u21c5\u21e1'"$ahead"$'\u21e3'"$behind"$'%f '
    has_status=1
  elif (( ahead )); then
    out+=$'%F{cyan}\u21e1'"$ahead"$'%f '
    has_status=1
  elif (( behind )); then
    out+=$'%F{cyan}\u21e3'"$behind"$'%f '
    has_status=1
  fi

  (( has_status )) || out+=$'%F{cyan}\uf00c%f '
  print -r -- ${out% }
}

# directory: truncation_length = 2 -> %2~ renders ".../parent/child"
PROMPT=$'%B%F{cyan}%2~%f%b $(__starship_git)\n%(?.%B%F{cyan}'$'\u276f''%f%b.%B%F{red}'$'\u2717''%f%b) '

# Transient prompt (olets/zsh-transient-prompt): finished lines collapse to character.
TRANSIENT_PROMPT_PROMPT=$PROMPT
TRANSIENT_PROMPT_RPROMPT='$(vi_mode_prompt_info)'
TRANSIENT_PROMPT_TRANSIENT_PROMPT=$'%(?.%B%F{cyan}'$'\u276f''%f%b.%B%F{red}'$'\u2717''%f%b) '
TRANSIENT_PROMPT_TRANSIENT_RPROMPT=''
typeset -g TRANSIENT_PROMPT_PROMPT TRANSIENT_PROMPT_RPROMPT
typeset -g TRANSIENT_PROMPT_TRANSIENT_PROMPT TRANSIENT_PROMPT_TRANSIENT_RPROMPT

# starship stays disabled; this zsh code is the working equivalent.
# eval "$(starship init zsh)"
sshd
