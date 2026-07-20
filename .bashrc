# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# ======= My Config =======
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519_work
ssh-add ~/.ssh/id_ed25519_personal
ssh-add -l

eval "$(devbox global shellenv)"
eval "$(direnv hook bash)"

webp() {
    local quality="${1:-80}"
    local width="${2:-0}"

    mkdir -p output

    shopt -s nullglob
    for img in *.{jpg,jpeg,png,JPG,JPEG,PNG}; do
        cwebp \
            -q "$quality" \
            -resize "$width" 0 \
            "$img" \
            -o "output/${img%.*}.webp"
    done
    shopt -u nullglob
}
# ======= End =======
