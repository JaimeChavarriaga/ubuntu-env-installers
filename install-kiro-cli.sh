#!/bin/bash

## Installation instructions
## https://code.visualstudio.com/docs/setup/linux

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# install MS repostory if it is not installed
if [ ! -f "$HOME/installers/kiro-cli.deb" ]; then

  # download installer
  wget https://desktop-release.q.us-east-1.amazonaws.com/latest/kiro-cli.deb

fi

# install using the installer
sudo dpkg -i kiro-cli.deb
sudo apt-get install -f

