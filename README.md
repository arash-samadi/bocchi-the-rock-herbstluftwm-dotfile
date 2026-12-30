<img width="368" height="303" alt="rofi" src="https://github.com/user-attachments/assets/027910e8-feed-4db7-8e19-79fef3b379b1" />

# bocchi-the-rock-herbstluftwm-dotfile
this is the **new** bocchi the rock herbstluftwm dotfile
including 
- less ai generated code (mostly manually configured with some ai help)
- easier wallpaper changing
- better looking blur and no round curve
- more fetures
# screenshots of the rice
### static wallpapers

<img width="1919" height="1079" alt="2026-12-30_22-39" src="https://github.com/user-attachments/assets/077fc458-3063-4265-9917-3f8252b4c636" />

<img width="1919" height="1079" alt="2026-12-30_22-41" src="https://github.com/user-attachments/assets/b022e594-986f-4467-9ec6-b5ff9ca03bb3" />

<img width="1919" height="1079" alt="2026-12-30_22-42" src="https://github.com/user-attachments/assets/421eb8f8-c5dd-445a-a84e-cf3787274024" />

<img width="1919" height="1079" alt="2026-12-30_22-44" src="https://github.com/user-attachments/assets/719bb192-c0a3-4fb1-b4a3-94ff55e97b90" />

### live  wallpaers

# Installation
**you need to have these fonts/programs in order this dotfile works**
- rofi
- ft-lab picom **only** (you can install this fork of picom in https://github.com/r0-zero/picom)
- polybar
- alacritty (or any other prefered teminal just set the font to hack and opacity 0)
- hack font and its symbols

the installation is very simple you just put background.png in your home directory and copy paste the configs directrory in the .config folder
if you want to use anyother terminal thats not alacritty you should make a config that has opacity = 0 and uses hack font and also change **$terminal** in the autostart (aka config of herbstluftwm)
# keybinds 
* <kbd>Super</kbd> + <kbd>Space</kbd> — Open app launcher (`rofi`)
* <kbd>Super</kbd> + <kbd>Enter</kbd> — Open terminal (`alacritty`)
* <kbd>Super</kbd> + <kbd>f</kbd> — Toggle floating mode
* <kbd>Super</kbd> + <kbd>Tab</kbd> — Cycle frame / grid layouts
