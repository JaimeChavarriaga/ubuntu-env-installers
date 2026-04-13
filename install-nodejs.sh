#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# download and install nvm
sudo apt-get install -y -f curl
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash
  

# install using the nvm installer
nvm install 22
nvm use 22
nvm alias default 22
