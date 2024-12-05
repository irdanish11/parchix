#!/bin/bash

printf "\n\nCopying configs...\n\n"
cd home && cp -rv .config ~/
cp -v .i3blocks.conf ~/
cp -v .vimrc ~/
cp -v .zshrc ~/

printf "\n\nCopying backgrounds...\n\n"
cp -rv bg/ ~/Pictures
cd ..
