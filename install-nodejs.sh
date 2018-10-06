#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# Check if Node.js PPA installer was downloaded
if [ ! -f "$HOME/installers/nodesource_setup.sh" ]; then

  # download and install microsoft keys 
  sudo apt-get install -y -f curl
  curl -sL https://deb.nodesource.com/setup_8.x -o $HOME/installers/nodesource_setup.sh

  # install repository
  sudo bash $HOME/installers/nodesource_setup.sh

fi

# install using the installer
sudo apt-get install -y -f nodejs 
