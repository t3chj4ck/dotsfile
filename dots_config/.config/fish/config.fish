
# Environment
set -gx EDITOR nvim

# PATH
fish_add_path $HOME/.dotnet/tools
fish_add_path $HOME/script
fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/.npm-global/bin
fish_add_path $HOME/.local/bin

# XDG
set -gx XDG_DATA_DIRS \
    $XDG_DATA_DIRS \
    $HOME/.local/share/flatpak/exports/share \
    /var/lib/flatpak/exports/share

# Starship prompt
starship init fish | source
