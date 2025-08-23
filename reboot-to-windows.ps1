# Script to reboot Windows and skip the boot menu.
# Disables the Windows boot menu which can cause a black screen
# awaiting user input. After updating settings, it restarts the computer.

# Hide boot menu and set timeout to zero so Windows starts automatically
bcdedit /set {bootmgr} displaybootmenu no
bcdedit /timeout 0

# Force an immediate restart
Restart-Computer -Force
