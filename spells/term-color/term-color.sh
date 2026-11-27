#!/bin/sh

if [ -f ~/.config/alacritty.toml ] ; then
  if [ ! -f ~/.config/alacritty.toml.back ] ; then
    cp ~/.config/alacritty.toml ~/.config/alacritty.toml.back
  fi
fi
cat alacritty.toml > ~/.config/alacritty.toml
