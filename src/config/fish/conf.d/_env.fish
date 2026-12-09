### Environment

## Path
set -l path_additions \
    $HOME/.cargo/bin \
    (set -q XDG_BIN_HOME; and echo $XDG_BIN_HOME; or echo $HOME/.local/bin)

fish_add_path --global --move --path $path_additions

# Mise
mise activate fish | source

## Tools
set -gx LESS "--mouse --quit-if-one-screen --raw-control-chars"
set -gx FZF_DEFAULT_OPTS "--color base16"

# Editor
set -gx EDITOR (command -s nvim vim vi nano; echo $EDITOR)[1]
set -gx VISUAL (string match -r '.+' $EDITOR $VISUAL)[1]
