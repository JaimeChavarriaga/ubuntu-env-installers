#!/bin/bash

# Check if the installers directory exists
if [ ! -d "$HOME/installers" ]; then
  mkdir $HOME/installers
fi

# Download eclipse if it has been not downloaded
if [ ! -f $HOME/installers/eclipse-cpp-oxygen-1a-linux-gtk-x86_64.tar.gz ]; then
  wget http://ftp.osuosl.org/pub/eclipse/technology/epp/downloads/release/oxygen/1a/eclipse-cpp-oxygen-1a-linux-gtk-x86_64.tar.gz -O $HOME/installers/eclipse-cpp-oxygen-1a-linux-gtk-x86_64.tar.gz
fi

# Install eclipse
if [ ! -d "$HOME/software" ]; then
  mkdir $HOME/software
fi
cd $HOME/software
tar xvfz $HOME/installers/eclipse-cpp-oxygen-1a-linux-gtk-x86_64.tar.gz
