#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# install MS repostory if it is not installed
# if [ ! -f /etc/apt/sources.list.d/vscode.list ]; then

  # download and install microsoft keys 
  sudo apt-get install -y -f curl
  curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg
  sudo install -o root -g root -m 644 microsoft.gpg /etc/apt/trusted.gpg.d/
  # sudo mv microsoft.gpg /etc/apt/trusted.gpg.d/microsoft.gpg

  # add microsoft repository
  sudo sh -c 'echo "deb [arch=amd64] http://packages.microsoft.com/repos/vscode stable main" > /etc/apt/sources.list.d/vscode.list'

  # install option to install apt using https
  sudo apt-get install -y -f apt-transport-https
  sudo apt-get update

# fi

# install using the installer
sudo apt-get install -y -f code 
