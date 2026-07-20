#! /bin/zsh

option=$(printf "fastfetch\nhyprland\nkitty\nneovim\nrofi\ntmux\nwaybar\nzsh" | rofi -dmenu -p "Edit Config")

case "$option" in
    "fastfetch") kitty --hold nvim ~/.config/fastfetch/config.jsonc ;;
    "hyprland") kitty --hold nvim ~/.config/hypr/ ;;
    "kitty") kitty --hold nvim ~/.config/kitty/kitty.conf ;;
    "neovim") kitty --hold nvim ~/.config/nvim/ ;;
    "rofi") kitty --hold nvim ~/.config/rofi/ ;;
    "tmux") kitty --hold nvim ~/.config/tmux/ ;;
    "waybar") kitty --hold nvim ~/.config/waybar/ ;;
    "zsh") kitty --hold nvim ~/.zshrc ;;
esac
