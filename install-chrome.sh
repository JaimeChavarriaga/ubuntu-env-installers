#!/bin/bash

# Ubuntu 14.04 requires an update to the NSS library
if [[ `lsb_release -rs` == "14.04" ]]; then
  sudo apt-get install -y libnss3
fi

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# We use the same /home for many Ubuntu versions
# download the installer if its was not downloaded before
if [ ! -f $HOME/installers/google-chrome-stable_current_amd64.deb ]; then 
  wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb -O $HOME/installers/google-chrome-stable_current_amd64.deb
fi

# install using the installer
sudo dpkg -i --force-depends $HOME/installers/google-chrome-stable_current_amd64.deb
sudo apt-get install -y -f
