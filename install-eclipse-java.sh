#!/bin/bash

# If Eclipse JDT has been not installed
if [ -d "$HOME/eclipse-cpp" ]; then

  echo "Eclipse CPP already installed"

else

  # Check if the installers directory exists
  if [ ! -d "$HOME/installers" ]; then
    mkdir $HOME/installers
  fi

  # Download eclipse if it has been not downloaded
  if [ ! -f $HOME/installers/eclipse-java-oxygen-1a-linux-gtk-x86_64.tar.gz ]; then
    wget http://ftp.osuosl.org/pub/eclipse/technology/epp/downloads/release/oxygen/1a/eclipse-java-oxygen-1a-linux-gtk-x86_64.tar.gz -O $HOME/installers/eclipse-java-oxygen-1a-linux-gtk-x86_64.tar.gz
  fi

  # Install eclipse
  if [ ! -d "$HOME/software" ]; then
    mkdir $HOME/software
  fi
  cd $HOME/software
  tar xvfz $HOME/installers/eclipse-java-oxygen-1a-linux-gtk-x86_64.tar.gz

  # Rename eclipse folder to eclipse-java
  mv $HOME/software/eclipse $HOME/software/eclipse-java

fi
