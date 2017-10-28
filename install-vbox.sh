#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# Download VitualBox if it has been not downloaded
if [ ! -f $HOME/installers/virtualbox-5.2_5.2.0-118431~Ubuntu~zesty_amd64.deb ]; then
  wget http://download.virtualbox.org/virtualbox/5.2.0/virtualbox-5.2_5.2.0-118431~Ubuntu~zesty_amd64.deb -O $HOME/installers/virtualbox-5.2_5.2.0-118431~Ubuntu~zesty_amd64.deb
  wget http://download.virtualbox.org/virtualbox/5.2.0/Oracle_VM_VirtualBox_Extension_Pack-5.2.0.vbox-extpack -O $HOME/installers/Oracle_VM_VirtualBox_Extension_Pack-5.2.0.vbox-extpack
fi

echo "Installing VirtualBox"
sudo dpkg -i --force-depends $HOME/installers/virtualbox-5.2_5.2.0-118431~Ubuntu~zesty_amd64.deb
sudo apt-get install -y -f


echo "Installing Virtual Box Extensions"
sudo VBoxManage extpack install $HOME/installers/Oracle_VM_VirtualBox_Extension_Pack-5.2.0.vbox-extpack --accept-license=b674970f720eb020ad18926a9268607089cc1703908696d24a04aa870f34c8e8

sudo VBoxManage list extpacks
