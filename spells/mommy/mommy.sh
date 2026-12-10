#!/bin/sh

nix profile add nixpkgs#mommy

printf '%s\n' "PROMPT_COMMAND='mommy -1 -s \$?; '\"\$PROMPT_COMMAND\"" >> ~/.bashrc
