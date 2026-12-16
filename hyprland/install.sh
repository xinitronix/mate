#!/bin/sh
login=$(cat  ../../accounts/user | awk '{print $1}' |  head -n1)
CURRENTDIRECTORY=$(pwd)
mkdir -p   /home/$login/.config/hypr
mkdir -p   /home/$login/.config/waybar
cp $CURRENTDIRECTORY/hyprland.lua /home/$login/.config/hypr
cp $CURRENTDIRECTORY/config.jsonc /home/$login/.config/waybar
chown  -R      $login:wheel                /home/$login/.config/hypr
chown  -R      $login:wheel                /home/$login/.config/waybar
cp $CURRENTDIRECTORY/start-hypr.sh  /home/$login/
chown  -R      $login:wheel   /home/$login/start-hypr.sh