_aliases_play_sound() {
    local sound_file="$1"

    if [ -n "$sound_file" ] && [ -f "$sound_file" ] && command -v afplay >/dev/null 2>&1; then
        afplay "$sound_file" >/dev/null 2>&1
    fi
}

if [ -n "$ZSH_VERSION" ]; then
    typeset -A _aliases_sounds
fi

_aliases_register_sound() {
    local name="$1"
    local sound_file="$2"

    if [ -n "$ZSH_VERSION" ] && [ -n "$name" ] && [ -n "$sound_file" ]; then
        _aliases_sounds[$name]="$sound_file"
    fi
}

for f in ~/.aliases/src/*.sh
do
    . $f
done
