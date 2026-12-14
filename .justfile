# kit - Global justfile
#
# https://gist.github.com/eddy-22/30eaf8e7e83a1d418f2ed9cde7bdad22/5811ccde2cd6b672362dd3d7563d7469cbc84727
#

# Make variables declared here available to modules
set export

home := env_var_or_default("HOME", justfile_directory())
conf := join(home, ".config", "just")

# Detect OS
os := if os() == "macos" { "darwin" } else { "linux" }
brew_prefix := if os() == "macos" { "/opt/homebrew" } else { "/home/linuxbrew/.linuxbrew" }

# Print out all variables
[private]
debug:
    @echo {{home}}
    @echo {{conf}}


# You cannot use functions in mod declarations, unfortunately
mod system '.config/just/system.just'
mod dotfiles '.config/just/dotfiles.just'
mod dev '.config/just/development.just'
mod nvim '.config/just/nvim.just'
