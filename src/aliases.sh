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
    searchString="alias "
    replaceString=""
    sed -i '' "s/$searchString/$replaceString/g" "$tempFile"
    searchString="="
    replaceString=""
    sed -i '' "s/$searchString.*$/$replaceString/g" "$tempFile"

    while read -r l; do
        case "$l" in
            *\?) continue ;;
        esac
        echo "$l"
        eval "${l}\\?"
        echo ""
    done < "$tempFile"

    rm -f "$tempFile"
}
