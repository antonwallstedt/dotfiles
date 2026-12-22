#!/usr/bin/env zsh
# Only settings with no toggle in System Settings. The rest: checklist.md.
# Move a checklist item here once it has survived a macOS update.
emulate -L zsh
setopt err_exit

# Holding a key repeats it instead of showing accents (vim's hjkl)
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false

# No .DS_Store files on network drives and USB sticks
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# Screenshots without the window shadow
defaults write com.apple.screencapture disable-shadow -bool true
killall SystemUIServer 2>/dev/null || true

echo "done. log out and in for key repeat to apply everywhere."
