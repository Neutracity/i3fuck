#!/bin/sh

nix profile install nixpkgs#sl

echo "alias ls='command sl'" >> ~/.bashrc
echo "alias cd='command sl'" >> ~/.bashrc
echo "alias vim='command sl'" >> ~/.bashrc
echo "alias nano='command sl'" >> ~/.bashrc
echo "alias emacs='command sl'" >> ~/.bashrc
echo "alias cat='command sl'" >> ~/.bashrc

source ~/.bashrc
