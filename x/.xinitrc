!/bin/bash

# Set wallpaper (must run before dwm starts)
primaryWallpaper=$(cat $HOME/.config/wallust/wallpaper_path/primaryWallpaper)
xwallpaper --output HDMI-1 --zoom $primaryWallpaper

secondaryWallpaper=$(cat $HOME/.config/wallust/wallpaper_path/secondaryWallpaper)
xwallpaper --output eDP-1 --zoom $secondaryWallpaper


# Has to be before exec dwm, for dmenu to inherit 
export PATH=/usr/local/bin:$PATH 
export PATH="$HOME/.scripts/:$PATH"

unclutter --timeout 3 &

# Load key remaps if .Xmodmap exists
[[ -f ~/.Xmodmap ]] && xmodmap ~/.Xmodmap

# Start X compositor for transparency/blur
picom &

xkbet mousekeys
xkbset exp =mousekeys
xkbset ma 60 10 3 10 0

xrandr --output eDP-1 --auto \
 --output HDMI-1 --auto --right-of eDP-1 --primary


~/.scripts/statusbar.sh &

# Launch dwm as the main window manager
exec dwm
xdotool key alt+F5 #For dwm and dwmenu wallust colors 

