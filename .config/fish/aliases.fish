# File system
alias ls='ls -F --group-directories-first --color'
alias lsl='eza -lh --group-directories-first --icons=auto'
alias lsla='eza -alh --group-directories-first --icons=auto'
alias lsa='ls -a'
alias lt='eza --tree --level=2 --long --icons --git'
alias lta='lt -a'
alias tree='eza -F --group-directories-first --tree --level=3'

# Tools
alias d='docker'
alias r='rails'

# Git
alias g='git'
alias gcm='git commit -m'
alias gcam='git commit -a -m'
alias gcad='git commit -a --amend'

# Misc
alias load='source ~/.config/fish/config.fish'
alias v='vim'
alias t='tmux attach || tmux new-session -s main'
alias kt='tmux kill-server'
alias b='brightnessctl'
alias y='yazi'

# alias f="printf '\033[2J\033[H' && echo '\n' && fastfetch"
alias f="printf '\033[2J\033[H' && fastfetch"

alias mysqlDisable='sudo systemctl disable mysqld'
alias mysqlStart='sudo systemctl start mysqld'

alias nopen='/home/kami-sama/dotfiles/.config/scripts/nvim_file_current_dir.sh'
alias event='/home/kami-sama/dotfiles/.config/scripts/github_activity_less.sh'

alias rain='terminal-rain --rain-color magenta --lightning-color white'
alias goal='~/.goal.sh'

alias dockerls='docker ps --format "table {{.ID}}\t{{.Image}}\t{{.Ports}}\t{{.Names}}\t{{.Status}}"'

alias p='echo "Battery Percentage "(cat /sys/class/power_supply/BAT0/capacity)"%"'

alias archclean='yay -Yc'
alias mpvtty='mpv --vo=drm'

alias batterystat='upower -i /org/freedesktop/UPower/devices/battery_BAT0 | less'

alias ktinit='/home/kami-sama/dotfiles/.config/scripts/kotlin_simple_project_setup.sh'

alias ani='ani-cli -q best'
alias anidub='ani-cli --dub -q best'

alias gitlog='git log --graph --all --oneline'
# alias gotest='go test -v'
alias gotest='gotestsum ./...'

alias yt='youtube'
alias chat='chatgpt'

alias yt-dow='yt-dlp -f "bv*[height<=1080]+ba" --embed-chapters'
alias yt-dow-hi='yt-dlp --embed-chapters --embed-thumbnail --merge-output-format mkv'

alias gitp='xdg-open "https://github.com/RupenderSinghRathore"'

alias fixfuckingdolphin='sudo pacman -S archlinux-xdg-menu && XDG_MENU_PREFIX=arch- kbuildsycoca6'

alias wifi='nmcli device wifi'

alias clangc='clang -fsanitize=address -Iinclude -Wall -g -Werror'
alias gccglib='gcc main.c (pkg-config --cflags --libs glib-2.0)'

alias cleanup_class_files='find -name "*.class" -exec rm {} +'

alias oslectures='zen /home/kami-sama/Documents/OS/os-lectures/index.html'

alias ssharch='ssh kami-sama@192.168.122.245'
alias sshkali='ssh kami-sama@192.168.122.234'

alias leetq='leetcode_questions'

alias gobuild='go build -gcflags="all=-N -l"'

alias yay-update='yay -Syu --noconfirm --sudoloop'

alias sys-update='yay && flatpak update'

alias Yazi='kitty -e yazi'

alias gpu-stat='sudo radeontop -b 03:00.0'

# nvim/nvr logic
if set -q NVIM
    alias n='nvr --remote'
else
    alias n='nvim'
end

alias tldr-fzf="bash -c 'tldr -l | fzf --preview \"tldr {1} --color=always\" --preview-window=right,70% | xargs tldr'"

alias te="text-editor"
alias emcc="/usr/lib/emscripten/emcc"
alias storage="dua i"

# Configure once 
alias cmc='cmake -B build -DCMAKE_BUILD_TYPE=Debug'
# Debug build
alias cmd='cmake --build build'
# Build and run tests
alias cmt='cmake --build build && ctest --test-dir build --output-on-failure'
# alias cmt='cmake --build build && CTEST_OUTPUT_COLOR=1 CLICOLOR_FORCE=1 ctest --test-dir build --output-on-failure'
# Run the main binary quickly after building
alias cmr='cmake --build build && ./build/rush'
# Switch to Release build mode
alias cmrel='cmake -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build'
# Bear for LSP
alias cmb='bear -- cmake --build build' 
