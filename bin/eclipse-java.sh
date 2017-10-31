#!/bin/bash

# Is Eclipse installed ?
if [ ! -d "$HOME/software/eclipse-java" ]; then
  $HOME/ubuntu-env-installers/install-eclipse-java.sh
fi

# Is it running in an external X windows
if [ "$DISPLAY" != ":0" ] && [ "$DISPLAY" != ":1" ]; then

  echo "Running Eclipse not in console"

  # Is xfce4 not running ?
  if ! pgrep "xfce4-session" > /dev/null; then
    startxfce4 &> $HOME/logs/xfce4.log &
    sleep 1 
  else
    echo "xfc4 is running"
  fi

else
  echo "Running in console"
fi

if [ ! -d "$HOME/logs" ]; then
  mkdir $HOME/logs
fi

# Run Eclipse
$HOME/software/eclipse-java/eclipse &> $HOME/logs/eclipse-java.log  &
