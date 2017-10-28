#!/bin/bash

# This works on Ubuntu 17.04 
if [[ ! `lsb_release -rs` == "17.04" ]]; then
 echo This installer works on Ubuntu 17.04 
 exit
fi

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi


# We use the same /home for many Ubuntu versions
# download the installer if its was not downloaded before
if [ ! -f  $HOME/installers/intel-graphics-udpate-tool_2.0.5_amd64.deb  ]; then 
  wget https://download.01.org/gfx/ubuntu/17.04/main/pool/main/i/intel-graphics-update-tool/intel-graphics-update-tool_2.0.5_amd64.deb -O $HOME/installers/intel-graphics-udpate-tool_2.0.5_amd64.deb 
fi

# Install the PGP Key for Intel packages
if [ ! -f $HOME/installers/RPM-GPG-GROUP-KEY-ilg ];then
  wget https://download.01.org/gfx/RPM-GPG-GROUP-KEY-ilg -O $HOME/installers/RPM-GPG-GROUP-KEY-ilg
  sudo apt-key add $HOME/installers/RPM-GPG-GROUP-KEY-ilg
fi

# install using the installer
sudo dpkg -i --force-depends $HOME/installers/intel-graphics-udpate-tool_2.0.5_amd64.deb 
sudo apt-get install -y -f

# run graphical installer
intel-graphics-update-tool &
