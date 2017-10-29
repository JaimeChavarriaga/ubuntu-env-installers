#!/bin/bash

# If Eclipse CPP has not been installed
if [ -d "$HOME/software/eclipse-cpp" ]; then

  echo "Eclipse CPP already installed"

else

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

  # Rename eclipse folder to eclipse-cpp
  mv $HOME/software/eclipse $HOME/software/eclipse-cpp

fi

# Add script to run eclipse to the $HOME/bin
if [ ! -f $HOME/bin/eclipse-cpp.sh ]; then
  cp $HOME/ubuntu-env-installers/bin/eclipse-cpp.sh $HOME/bin/eclipse-cpp.sh
  cp $HOME/ubuntu-env-installers/bin/eclipse.sh $HOME/bin/eclipse.sh
fi
