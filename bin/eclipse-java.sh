#!/bin/bash

# Is Eclipse installed ?
if [ ! -d "$HOME/software/eclipse-java" ]; then
  $HOME/ubuntu-env-installers/install-eclipse-java.sh
fi

# Is it running in an external X windows
if [ "$DISPLAY" != ":0" ]; then

  echo "Running Eclipse not in console"

  # Is xfce4 not running ?
  if ! pgrep "xfce4-session" > /dev/null; then
    startxfce4 &> $HOME/logs/xfce4.log &
    sleep 1 
  else
    echo "xfc4 is running"
  fi

fi

# Run Eclipse
$HOME/software/eclipse-java/eclipse &> $HOME/logs/eclipse-java.log  &
