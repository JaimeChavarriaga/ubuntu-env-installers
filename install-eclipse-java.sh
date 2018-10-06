#!/bin/bash

# If Eclipse JDT has been not installed
if [ -d "$HOME/software/eclipse-java" ]; then

  echo "Eclipse JDT already installed"

else

  # Check if the installers directory exists
  if [ ! -d "$HOME/installers" ]; then
    mkdir $HOME/installers
  fi

  # Download eclipse if it has been not downloaded
  if [ ! -f $HOME/installers/eclipse-java-2018-09-linux-gtk-x86_64.tar.gz ]; then
    wget http://ftp.osuosl.org/pub/eclipse/technology/epp/downloads/release/2018-09/R/eclipse-java-2018-09-linux-gtk-x86_64.tar.gz -O $HOME/installers/eclipse-java-2018-09-linux-gtk-x86_64.tar.gz
  fi

  # Install eclipse
  if [ ! -d "$HOME/software" ]; then
    mkdir $HOME/software
  fi
  cd $HOME/software
  tar xvfz $HOME/installers/eclipse-java-2018-09-linux-gtk-x86_64.tar.gz

  # Rename eclipse folder to eclipse-java
  if [ -d "$HOME/software/eclipse-java" ]; then
    rm -Rf $HOME/software/eclipse-java
  fi
  mv $HOME/software/eclipse $HOME/software/eclipse-java

fi

# Add script to run eclipse to the $HOME/bin
if [ ! -f $HOME/bin/eclipse-java.sh ]; then
  cp $HOME/ubuntu-env-installers/bin/eclipse-java.sh $HOME/bin/eclipse-java.sh
fi
