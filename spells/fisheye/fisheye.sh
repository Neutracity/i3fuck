#/bin/sh


if [ "$1" != "--daemon" ]; then
  nohup "$0" --daemon "$@" > /dev/null 2>&1 &
  exit 0
fi

cp fisheye.glsl ~/.config/fisheye.glsl
cp picom.conf ~/.config/picom.conf
nohup nix run nixpkgs#picom 
disown
