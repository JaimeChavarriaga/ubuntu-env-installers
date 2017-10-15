#!/bin/bash

if [ ! -f phoronix-test-suite_7.4.0_all.deb ]; then
  wget http://phoronix-test-suite.com/releases/repo/pts.debian/files/phoronix-test-suite_7.4.0_all.deb
fi

sudo dpkg -i --force-depends  phoronix-test-suite_7.4.0_all.deb 
sudo apt-get install -y -f
