#!/bin/bash

# This is deb specific...
sudo apt install dnsutils curl

sudo mkdir /opt/dyndesec
sudo cp * /opt/dyndesec/
sudo cp dyndesec.service dyndesec.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now dyndesec
