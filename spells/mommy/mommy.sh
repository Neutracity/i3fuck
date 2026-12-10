#!/bin/sh

nix profile install nixpkgs#mommy

echo "export PROMPT_COMMAND='MOMMY=$(mommy)'" > ~/.bashrc

