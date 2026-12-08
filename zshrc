# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Check if there's a pending Neovim restart from a previous session

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
if [[ -r "$ZSH/custom/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh" ]]; then
  source "$ZSH/custom/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh"
elif [[ -r /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh
fi
# Drop the old scripts path inherited from shells started before the move.
path=("${(@)path:#"$HOME/sysscripts"}")
export PATH="$PATH:$HOME/.files/scripts"
export PATH="$PATH:/home/donal/.local/share/gem/ruby/3.0.0/bin"
export PATH="$PATH:/home/donal/.local/bin"
export PATH="$PATH:/home/donal/.cargo/bin"
export PATH="$PATH:/home/donal/.pyenv/bin"
export PATH="$PATH:/home/donal/go/bin"

export CAPACITOR_ANDROID_STUDIO_PATH=/opt/android-studio/bin/studio
export ANDROID_HOME=/home/donal/Android/Sdk
export ANDROID_TARGET=R5CW10W8ZGV
# export ANDROID_TARGET=Medium_Phone

export BROWSER=/usr/bin/vivaldi-stable
export GPG_TTY=$(tty)

# Select the Oh My Zsh theme by short hostname.
case "${HOST%%.*}" in
  lap|donal-thinkpad) ZSH_THEME="bira" ;;
  andy)              ZSH_THEME="robbyrussell" ;;
  janus)             ZSH_THEME="agnoster" ;;
  *)                 ZSH_THEME="af-magic" ;;
esac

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
# zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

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

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='nvim'
else
  export EDITOR='nvim'
fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
#
if [ -f ~/.zsh_aliases ]; then
  source ~/.zsh_aliases
fi

setopt extendedglob

unsetopt correct_all

eval "$(zoxide init zsh)"
if (( $+commands[pyenv] )); then
  eval "$(pyenv init -)"
  if command pyenv commands | command grep -Fx virtualenv-init >/dev/null; then
    eval "$(pyenv virtualenv-init -)"
  fi
fi

# source /home/donal/.config/broot/launcher/bash/br

# stub nvm until you actually call it
command -v nvm &>/dev/null || \
  function nvm() { source "/home/$USER/.nvm/nvm.sh" && nvm "$@"; }

# same for npm/npx if you use them as functions
command -v npm &>/dev/null || \
  function npm() { source "/home/$USER/.nvm/nvm.sh" && npm "$@"; }

bindkey '^I'   		menu-complete       		# tab          			| complete
bindkey '^[^[[Z'  	reverse-menu-complete 		# ctrl + shift + tab 	| complete backwards
bindkey '^[[Z' 		autosuggest-accept  		# shift + tab  			| autosuggest

[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
