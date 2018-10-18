#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# Download installer files

# download wps-office
if [ ! -f "$HOME/installers/wps-office_10.1.0.6757_amd64.deb" ]; then
  cd $HOME/installers
  wget http://kdl.cc.ksosoft.com/wps-community/download/6757/wps-office_10.1.0.6757_amd64.deb
fi

# download wps-office fonts
if [ ! -f "$HOME/installers/wps-office-fonts_1.0_all.deb" ]; then
  cd $HOME/installers
  wget http://kdl.cc.ksosoft.com/wps-community/download/fonts/wps-office-fonts_1.0_all.deb
fi

# download english and spanish dictionaries
if [ ! -f "$HOME/installers/en_US.zip" ]; then
  cd $HOME/installers
  wget http://wps-community.org/download/dicts/en_US.zip
fi

if [ ! -f "$HOME/installers/es_ES.zip" ]; then
  cd $HOME/installers
  wget http://wps-community.org/download/dicts/es_ES.zip
fi

# install symbol fonts
if [ ! -f "$HOME/installers/ttf-wps-fonts" ]; then
  cd $HOME/installers
  git clone https://github.com/iamdh4/ttf-wps-fonts.git
  cd ttf-wps-fonts
  sudo bash install.sh
fi

# install xdg-utils to avoid errors configuring wps
sudo apt-get install -y xdg-utils

# install using the installer
sudo dpkg -i $HOME/installers/wps-office_10.1.0.6757_amd64.deb
sudo dpkg -i $HOME/installers/wps-office-fonts_1.0_all.deb

# install additional pre-requisites
sudo apt-get install -y -f
