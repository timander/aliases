function aliases() {
    listAllAliasesWithDocumentation
}
alias 'aliases?'='aliases\?'
function aliases\? {
    echo "Outputs a list of all aliases with a description about their function"
}

function listAllAliasesWithDocumentation {
    tempFile="$(mktemp -t aliases.XXXXXX)"
    alias >"$tempFile"
    sed -E -i '' \
        -e 's/^alias[[:space:]]+//' \
        -e 's/=.*$//' \
        -e "s/^'//" \
        -e "s/'$//" \
        "$tempFile"

    while read -r l; do
        case "$l" in
            *\?) ;;
            *) continue ;;
        esac
        command_name="${l%\?}"
        echo "$command_name"
        eval "${command_name}\\?"
        if [ -n "$ZSH_VERSION" ] && [ -n "${_aliases_sounds[$command_name]}" ]; then
            echo "Sound: ${_aliases_sounds[$command_name]}"
        else
            echo "Sound: (none)"
        fi
        echo ""
    done < "$tempFile"

    rm -f "$tempFile"
}
