# Debian-Sway-Setup

[Todos](https://github.com/Nico-Hei/Debian-Sway-Setup/blob/main/Todo.md)

## Debian installation
```
Debian 13.newest
Language: English
Location: Europe, Germany
Language Settings: US
Keymap: German

Hostname: macbook
Host Domain: speedport.ip (My Homerouters local domain)
Leave root password empty so the initial admin privileges will go to my own user

As I use debian besides my windows school installation i will manually partition my ssd.
-> Seperate /home partition

German mirror
-> deb.debian.org

No desktop environment

Standard system utilities
```

## Sway installation
### Setup:
```
Sway/Wayland installation (Handles Video, Mouse, Keyboard stuff):
sudo apt install sway

X11 Tools:
sudo apt install xwayland

// Not in use right now
display manager installation (to automatically start wayland and to show a visual login screen):
apt install sddm //

ln -s ~/Debian-Sway-Setup/Configs/Sway/config ~/.config/sway/config
```

## Debian/Sway configuration

### Git
```
sudo apt install git

git config --global --edit
-> Name: Nico, Email: nico@macbook.local

sudo apt install gh (Github Client)
-> Login with Github

Clone repo to root folder: git clone <this repo>
```

### Trixie backports (to install newer firmware)
```
sudo ln -s ~/Debian-Sway-Setup/Configs/Debian/apt/sources.list.d/debian-backports.sources /etc/apt/sources.list.d/debian-backports.sources

sudo apt update
	
=> To install backport software use: 
apt install -t trixie-backports <package>
```

### Intel xe graphics firmware
```
sudo apt install -t trixie-backports firmware-intel-graphics

sudo update-initramfs -u -k all

sudo reboot
```

### Network
#### Iwlwifi firmware (my laptop uses the latest gen intel core ultra 300 series and the wifi doesnt work out of the box)
```
sudo apt install -t trixie-backports linux-image-amd64 firmware-iwlwifi

sudo reboot
```

#### Setup
```
sudo apt install network-manager
sudo systemctl enable NetworkManager
sudo systemctl disable systemd-networkd

sudo nano /etc/NetworkManager/NetworkManager.conf 
Change: [ifupdown]
		managed=false 
to =true

// Priority for wifi to low (No wifi and ethernet at the same time)
sudo ln -s ~/Debian-Sway-Setup/Configs/Debian/etc/NetworkManager/conf.d/99-wifi-metric.conf /etc/NetworkManager/conf.d/99-wifi-metric.conf

sudo reboot
```

#### Usage
```
nmcli radio wifi on
nmcli device wifi list

nmcli device wifi connect "Wifi-Name" --ask
```

#### Notes
```
ip route get 1.1.1.1
```
to see active connection(wired/wifi)

even if ip a shows both network interfaces as up only 1 is being used

Creating connection for schools wifi:
```
Security: WPA/WPA2 Enterprise
Authentication: Protected EAP (PEAP)
<Checkbox> No CA certificate is required: Yes
Username:
Password:
```

### Audio
#### Setup
```
sudo apt install pipewire wireplumber pipewire-pulse pipewire-alsa

sudo apt install firmware-sof-signed firmware-linux-nonfree alsa-utils

systemctl --user --now enable pipewire pipewire-pulse wireplumber
```

#### Notes
If no sound device gets recognized try to install
the latest sof version yourself

https://github.com/thesofproject/sof-bin/releases

```
tar xzf sof-bin-v2.15.1.tar.gz

cd sof-bin-v2.15.1

./install.sh
```

### Software
`sudo apt install snapd` package manager

`sudo apt install pavucontrol` audio manager

#### Foot
Terminal

```
sudo snap install foot

mkdir -p ~/.config/foot

ln -s ~/Debian-Sway-Setup/Configs/Foot/foot.ini ~/.config/foot/foot.ini

Font:
sudo apt install fonts-cascadia-code
```

#### Fuzzel
Software menu

```
sudo apt install fuzzel

ln -s ~/Debian-Sway-Setup/Configs/Fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini
```

####
Traybar

```
sudo apt install waybar

mkdir ~/.config/waybar

ln -s ~/Debian-Sway-Setup/Configs/Waybar/* ~/.config/waybar/
```