#!/bin/bash

echo "Resetting XFCE appearance..."

# Reset GTK theme
xfconf-query -c xsettings -p /Net/ThemeName -s "Mint-Y"

# Reset icons
xfconf-query -c xsettings -p /Net/IconThemeName -s "Mint-Y"

# Reset cursor
xfconf-query -c xsettings -p /Gtk/CursorThemeName -s "DMZ-White"

# Reset font
xfconf-query -c xsettings -p /Gtk/FontName -s "Sans 10"

# Reset window manager theme
xfconf-query -c xfwm4 -p /general/theme -s "Mint-Y"

# Reset panel transparency
xfconf-query -c xfce4-panel -p /panels/panel-1/background-style -s 0
xfconf-query -c xfce4-panel -p /panels/panel-1/background-alpha -s 100

echo "Stopping Plank..."
pkill plank

echo "Removing installed packages..."

sudo apt remove --purge -y \
arc-theme \
papirus-icon-theme \
bibata-cursor-theme \
fonts-inter \
plank \
compton

sudo apt autoremove -y

echo ""
echo "Reset complete."
echo "Logout/Login recommended."