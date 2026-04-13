#!/bin/bash

## Installation instructions
## https://code.visualstudio.com/docs/setup/linux

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# install MS repostory if it is not installed
if [ ! -f /etc/apt/sources.list.d/vscode.list ]; then

  # download and install microsoft keys 
  # wget -q -O- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor | sudo tee /etc/apt/keyrings/microsoft.gpg
  wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
  sudo install -o root -g root -m 644 packages.microsoft.gpg /etc/apt/trusted.gpg.d/

  # add microsoft repository
  sudo sh -c 'echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/trusted.gpg.d/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list'

  # delete downloaded microsoft keys
  rm -f packages.microsoft.gpg

  # install option to install apt using https
  sudo apt-get install -y -f apt-transport-https
  sudo apt-get update

fi

# install using the installer
sudo apt-get install -y -f code-insiders   
