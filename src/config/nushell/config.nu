### Environment

## Path

# Mise
use ($nu.data-dir | path join mise.nu)

## Tools
$env.LESS = "--mouse --quit-if-one-screen --raw-control-chars"
$env.FZF_DEFAULT_OPTS = "--color base16"

# Editor
$env.EDITOR = (
    [nvim vim vi nano]
    | which ...$in
    | get 0?.path?
    | default $env.EDITOR?
)
$env.VISUAL = $env.EDITOR? | default $env.VISUAL?

### Config

use modules/activate.nu

$env.config.history.path = $nu.data-dir | path join history.txt
$env.config.show_banner = false

if $nu.is-interactive {
    activate zoxide { ^zoxide init nushell }
    activate fzf { ^fzf --nushell }

    # Prompt
    if (which ^starship | is-not-empty) {
        $env.TRANSIENT_PROMPT_COMMAND = { ^starship module character }
    }
    activate starship { ^starship init nu }
}
