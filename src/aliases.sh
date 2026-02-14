alias aliases="'listAllAliasesWithDocumentation'"
function aliases_help {
    echo "Outputs a list of all aliases with a description about their function"
}

function listAllAliasesWithDocumentation {
    tempFile="~/.aliases/alias_list.txt"
    touch $tempFile
    alias >$tempFile
    searchString="\alias "
    replaceString=""
    sed -i "s/$searchString/$replaceString/g" $tempFile
    searchString="="
    replaceString=""
    sed -i "s/$searchString.*$/$replaceString/g" $tempFile

    while read l; do
        echo "$l"
        eval "${l}_help"
        echo ""
    done < $tempFile
}
