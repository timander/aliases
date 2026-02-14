# aliases
Small, personal aliases and helper functions for zsh.

## Setup (macOS + zsh)
1) Clone or copy this repo to `~/.aliases`
2) Add this line to your `~/.zshrc`:
```
. ~/.aliases/init.sh
```
3) Reload your shell:
```
source ~/.zshrc
```

## Usage
- `aliases` prints a list of aliases and their help text.
- Any alias has a corresponding help function with a `?` suffix (escaped in zsh). Example: `ls?`

### Sound registration
To play a sound on success for a command, register it in the command file:
```
_aliases_register_sound reload "$HOME/.aliases/sounds/pump.mp3"
```
The `aliases` command will show the sound file (or `(none)`) for each command.

## Zsh note about `?`
In zsh, `?` is a glob wildcard. This repo uses a targeted alias so `mcd?` works without turning off glob errors globally.

The help function names still use an escaped question mark, and the alias maps the easy form to the escaped one:
```
alias 'mcd?'='mcd\?'
function ls\? {
	echo "Outputs a table list of the contents of the current directory."
}
```
Call it as `ls?` and zsh resolves it to the escaped name.

## Suggested organization
If you want this to grow, consider a small structure split:
- `src/aliases/*.sh` for pure aliases
- `src/functions/*.sh` for helper functions
- `src/core/*.sh` for shared helpers (like printing docs)

Then update `init.sh` to source each folder in order.

## Notes
- Forking makes it easy to keep your custom changes while pulling upstream updates.
