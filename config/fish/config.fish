source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function gdrive
    rclone mount gdrive: ~/gdrive --vfs-cache-mode full --vfs-cache-max-age 168h --daemon
end

function gdrive-stop
    fusermount -u ~/gdrive
end

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH


# Added by Antigravity CLI installer
set -gx PATH "$HOME/.local/bin" $PATH

# opencode
fish_add_path $HOME/.opencode/bin
