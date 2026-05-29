#!/bin/bash

echo "Updating system..."
sudo apt update

echo "Installing themes, icons, fonts, cursors..."
sudo apt install -y \
arc-theme \
papirus-icon-theme \
bibata-cursor-theme \
fonts-inter

echo "Installing XFCE tweaks..."
sudo apt install -y \
xfce4-goodies \
plank \
compton

echo "Applying settings..."

# GTK Theme
xfconf-query -c xsettings -p /Net/ThemeName -s "Arc-Lighter"

# Icons
xfconf-query -c xsettings -p /Net/IconThemeName -s "Papirus"

# Cursor
xfconf-query -c xsettings -p /Gtk/CursorThemeName -s "Bibata-Modern-Ice"

# Font
xfconf-query -c xsettings -p /Gtk/FontName -s "Inter 10"

# Window manager theme
xfconf-query -c xfwm4 -p /general/theme -s "Arc-Lighter"

# Enable compositor
xfconf-query -c xfwm4 -p /general/use_compositing -s true

echo "Creating transparent top panel..."

# Panel size
xfconf-query -c xfce4-panel -p /panels/panel-1/size -s 32

# Panel position top
xfconf-query -c xfce4-panel -p /panels/panel-1/position -s "p=6;x=0;y=0"

# Panel transparency
xfconf-query -c xfce4-panel -p /panels/panel-1/background-style -s 1
xfconf-query -c xfce4-panel -p /panels/panel-1/background-alpha -s 70

echo "Starting Plank dock..."
plank &

echo ""
echo "DONE!"
echo ""
echo "Recommended:"
echo "- Logout/Login once"
echo "- Open Plank preferences with: Ctrl + Right Click on dock"
echo "- Choose dark theme in Plank"
echo ""
echo "Your XFCE should now look modern, clean and premium."