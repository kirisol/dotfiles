### Environment

## Path
mut path_additions = [
    ($env.XDG_BIN_HOME? | default $"($env.HOME)/.local/bin")
    $"($env.HOME)/.cargo/bin"
]

$path_additions
| where {|path| $path | path exists }
| each {|path| if $path not-in $env.PATH { $env.PATH = $env.PATH | prepend $path } }

# Mise
if (which ^mise | is-not-empty) {
    ^mise activate nu | save ($nu.data-dir | path join mise.nu) --force
} else {
    echo | save ($nu.data-dir | path join mise.nu) --force
}
