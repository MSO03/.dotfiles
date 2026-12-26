set -o vi
#aliases not inherited by child processes so does not go in .bash_profile
alias firefox="nohup firefox 2> /dev/null &
rm nohup.out"

alias brave="nohup brave --no-sandbox 2> /dev/null &
rm nohup.out"


alias qutebrowser="nohup qutebrowser 2> /dev/null &
rm nohup.out"

export EDITOR="vim"
PS1='\[\e[38;5;196m\]\u\[\e[38;5;202m\]@\[\e[38;5;208m\]\H\[\e[38;5;64m\]\w\[\e[0m\]\\$'


pdf(){
	pdflatex -output-directory pdfs "$1"
	rm pdfs/template.log #Not working for some reason
}
# setxkbmap -option

export PATH=/usr/local/bin:$PATH #need to add shims to the path

export PATH="$HOME/.scripts/:$PATH"

eval "$(pyenv init -)"


complete -C /usr/bin/terraform terraform
terraform -install-autocomplete



# Wallust monitor selection. for 2ndMonitorStart.sh script
if [[ "$WALLUST_MONITOR" == "secondary" ]]; then
  wallust run "$(cat "$HOME/.config/wallust/wallpaper_path/secondaryWallpaper")"
else
  wallust run "$(cat "$HOME/.config/wallust/wallpaper_path/primaryWallpaper")"
fi

