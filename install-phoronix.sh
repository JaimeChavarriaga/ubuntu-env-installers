#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# Download phoronix installer
if [ ! -f $HOME/installers/phoronix-test-suite_7.4.0_all.deb ]; then
  wget http://phoronix-test-suite.com/releases/repo/pts.debian/files/phoronix-test-suite_7.4.0_all.deb -O $HOME/installers/phoronix-test-suite_7.4.0_all.deb
fi

sudo dpkg -i --force-depends  $HOME/installers/phoronix-test-suite_7.4.0_all.deb 
sudo apt-get install -y -f
