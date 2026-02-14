function ls() {
    command ls -A --color "$@"
}
alias 'ls?'='ls\?'
function ls\? {
    echo "Outputs a table list of the contents of the current directory."
}
