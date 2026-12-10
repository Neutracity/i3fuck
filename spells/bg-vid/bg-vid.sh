#/bin/sh


if [ "$1" != "--daemon" ]; then
  nohup "$0" --daemon "$@" > /dev/null 2>&1 &
  exit 0
fi

if [ -f ~/.config/alacritty.toml ] ; then
  if [ ! -f ~/.config/alacritty.toml.back ] ; then
    cp ~/.config/alacritty.toml ~/.config/alacritty.toml.back
  fi
fi
cat alacritty.toml > ~/.config/alacritty.toml

nix-shell -p mpv xdotool xwinwrap socat --command './i3-video-bg.sh -a vid.mp4'
cp picom.conf ~/.config/picom.conf
nohup nix run nixpkgs#picom 
disown
