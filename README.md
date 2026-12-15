# Debian-i3-Setup

[Todos](https://github.com/Nico-Hei/Debian-i3-Setup/blob/main/Todo.md)

## 1. Debian installation
	-> Debian 13.05.0
	-> Language: English
	-> Location: Europe, Germany
	-> Language Settings: US
	-> Keymap: German

	-> Hostname: macbook
	-> Host Domain: speedport.ip (My Homerouters local domain)
	-> Leave root password empty so the initial admin privileges will go to my own user

	-> As I use debian besides my windows school installation i will manually partition my ssd.
		-> Seperate /home partition

	-> German mirror
		-> deb.debian.org

	-> No desktop environment
	-> Standard system utilities

## 2. i3 installation
	-> X-Server installation (Handles Video, Mouse, Keyboard stuff)
		`apt install xorg`

	-> i3-Server installation(requires a X-Server)
		`apt install i3`

	-> display manager installation (to automatically start xorg and to show a visual login screen)
		`apt install lightdm`

=> Everything else is found either in the uploaded config files or will be written down below

## 3. i3 / Debian configuration

### Git
	1 `apt install git`
	2 `git config --global --edit`
		-> Name: Nico, Email: nico@macbook.local
	3 `apt install gh` (Github Client)
		-> Login with Github
	4 In root folder: `git clone <this repo>`
	5 `ln -s ~/Debian-i3-Setup/Configs/i3 ~/.config/i3`

### trixie backports (to install newer firmware)
	1 `sudo ln -s ~/Debian-i3-Setup/Configs/Debian/apt/sources.list.d/debian-backports.sources /etc/apt/sources.list.d/debian-backports.sources`
	2 `sudo apt update`
	
	= To install backport software use `apt install -t trixie-backports <package>`

### intel xe graphics
1 `sudo apt install -t trixie-backports firmware-intel-graphics`
2 `sudo update-initramfs -u -k all`
3 `sudo reboot`

### iwlwifi firmware (my laptop uses the latest gen intel core ultra 300 series and the wifi doesnt work out of the box)

1 `sudo apt update
sudo apt install -t trixie-backports linux-image-amd64 firmware-iwlwifi`

2 `sudo reboot`

### Network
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
sudo ln -s ~/Debian-i3-Setup/Configs/Debian/etc/NetworkManager/conf.d/99-wifi-metric.conf /etc/NetworkManager/conf.d/99-wifi-metric.conf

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

### i3 Status-Bar
	1 `apt install i3blocks`
	2 `mkdir ~/.config/i3blocks`
	3 `ln -s ~/Debian-i3-Setup/Configs/i3blocks/* ~/.config/i3blocks/`
	4 `chmod a+x ~/Debian-i3-Setup/Configs/i3blocks/scripts/*`

	NotInUse 1 `mkdir ~/.config/i3status`
	NotInUSe 2 `ln -s ~/Debian-i3-Setup/Configs/i3status/* ~/.config/i3status/`

### Wallpaper
	1 `apt install nitrogen`
	1.1 Add wallpaper folder to nitrogen ~/Pictures/Wallpapers

### Power-Profiles (AC -> Performance, No AC -> Balanced)
	1 `apt install power-profiles-daemon`
	2 `chmod a+x ~/Debian-i3-Setup/Scripts/SwitchPowerProfiles.sh`
	3 `sudo ln -s ~/Debian-i3-Setup/Rules/99-power-profile.rules /etc/udev/rules.d/` # If you use another user than nico you need to change the 99-power-profile.rules file to match your user
	4 `sudo udevadm control --reload-rules`
	5 `sudo udevadm trigger`

### Emojis
	1 `apt install fonts-noto-color-emoji`
	2 Restart
	! To pic emojis I just google an emoji picker, you could also install a software and create a keybind

### Touch-Pad

#### Single-Tap to click
	1 `apt install xinput`
	2.1 `xinput list`
	2.2 Copy name of touchpad, in my case Elan Touchpad
	3 Paste the name into i3 config, touch-pad, after set-prop

### Display

#### Screen saver
	Disabled via config

#### Timeout
	When plugged in the laptop disables display timeouts. When not plugged in the laptop turns off displays after 10min(Never suspends or turns off the laptop). This is set in the SwitchPowerProfiles script.

#### Eye-Comfort mode
	1 `apt install gammastep`
	2 `chmod a+x ~/Debian-i3-Setup/Scripts/ToggleEyeComfort.sh`
	! You can now use the shortcut Win+Period to enable or disable(toggle) eye comfort mode
	I manually configured the eye comfort level (2500k, default is 6500k). It has to be set in the script to be changed.

### Audio (The most anoying thing in existens)
	I use 1 monitor with audio via hdmi/dp, my internal laptop speakers, my jack hadphones, and sometimes a bluetooth speaker.

	#### STEP 1:
		1.1 `apt install pipewire-audio wireplumber`
		1.2 `systemctl --user enable --now pipewire wireplumber`
		1.3 `apt install firmware-sof-signed firmware-linux-nonfree` (Intel audio drivers)
	
	### STEP 2:
		2.1 `apt install alsa-utils` (alsamixer)
		---
		2.2.1 Open alsamixer
		2.2.2 Press f6 and select correct audio codec (Realtek)
		2.2.3 Unmute everything
		2.2.4 Select auto-mute and disable it
		2.2.5 Press escape to exit

	1--- Maybe not required anymore, audio setup is work in progress rn
	### STEP 3 ("No I dont want to disable my speakers when also using headphone jack!"):
		3.1 `mkdir -p ~/.config/wireplumber/wireplumber.conf.d/`
		3.2 `ln -s ~/Debian-i3-Setup/Configs/Wireplumber/99-ignore-jack.conf ~/.config/wireplumber/wireplumber.conf.d/`
		---
		3.3.1 Open hdajackretask as root
		3.3.2 Select correct audio codes (Realtek)
		3.3.3 Check "Show unconnected pins"
		3.3.4 Find internal speaker and check override
		3.3.5 Click "Apply now" then "Install boot override"
		---
		3.4 `systemctl --user restart pipewire wireplumber`
	1---

	### STEP 4:
		4.1 `apt install pavucontrol`
		4.1.1 Click on "Configuration" 
		4.1.2 Set "Built-in Audio" to "Pro Audio"

---

## 4. Software installation
	- Browser(Firefox): `apt install firefox-esr`

	- Password Manager(Bitwarden): 
		1 `wget -O bitwarden.deb "https://www.google.com/url?sa=t&source=web&rct=j&opi=89978449&url=https://bitwarden.com/download/%3Fapp%3Ddesktop%26platform%3Dlinux%26variant%3Ddeb&ved=2ahUKEwjaxsq2t92VAxVkQvEDHd_RH18QFnoECA4QAQ&usg=AOvVaw3xLFvdu0SraodYpFH40PxU"`
		2 `apt install ./bitwarden.deb`

	- Terminal(Alacritty): `apt install alacritty`
		-> New themes(Currently in use is "linux"): https://github.com/alacritty/alacritty-theme
		1 `mkdir ~/.config/alacritty`
		2 `ln -s ~/Debian-i3-Setup/Configs/Alacritty/* ~/.config/alacritty/`

	- Displaymanager(Arandr): `apt install arandr`

	- Filemanager(Thunar): `apt install thunar`

	- Programlauncher(Rofi): `apt install rofi`
		-> New themes(Currently in use rounded-gray-dark): https://github.com/newmanls/rofi-themes-collection/tree/master
		1 `mkdir /usr/share/rofi/themes`
		2 `sudo ln -s ~/Debian-i3-Setup/Configs/Rofi/Themes/* /usr/share/rofi/themes/`

	- Code & Default Text Editor(Visual Studio): 
		1 `wget -O vs_code.deb "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64"`
		2 `apt install ./vs_code.deb`

	- Encryption(VeraCrypt(To access my encrypted devices)): download deb from veracrypt website
		1 `wget -O veracrypt.deb "https://launchpad.net/veracrypt/trunk/1.26.29/+download/veracrypt-1.26.29-Debian-13-amd64.deb"`
		2 `apt install ./veracrypt.deb`
	
	- Hardwaremonitor(HTOP): `apt install htop`

	- SSH manager(Putty): `apt install putty`
	
	### All in one (Use in Downloads folder)
	`wget -O vs_code.deb "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64" && wget -O veracrypt.deb "https://launchpad.net/veracrypt/trunk/1.26.29/+download/veracrypt-1.26.29-Debian-13-amd64.deb" && wget -O bitwarden.deb "https://www.google.com/url?sa=t&source=web&rct=j&opi=89978449&url=https://bitwarden.com/download/%3Fapp%3Ddesktop%26platform%3Dlinux%26variant%3Ddeb&ved=2ahUKEwjaxsq2t92VAxVkQvEDHd_RH18QFnoECA4QAQ&usg=AOvVaw3xLFvdu0SraodYpFH40PxU" && sudo apt install -y firefox-esr alacritty arandr thunar rofi ./vs_code.deb ./veracrypt.deb ./bitwarden.deb htop putty`

---