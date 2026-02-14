function reload() {
    local reload_status

    source ~/.zshrc
    reload_status=$?
    if [ $reload_status -eq 0 ]; then
        _aliases_play_sound "$HOME/.aliases/sounds/pump.mp3"
    fi
    return $reload_status
}
_aliases_register_sound reload "$HOME/.aliases/sounds/pump.mp3"
alias 'reload?'='reload\?'
function reload\? {
    echo "Reloads or resets all aliases. (useful if making or pulling changes to the aliases files.)"
}
