#!/bin/bash
set -e
sudo apt-get update && sudo apt-get install -y curl git unzip xz-utils
git clone https://github.com/flutter/flutter.git -b stable $HOME/flutter
echo 'export PATH="$HOME/flutter/bin:$PATH"' >> $HOME/.bashrc
export PATH="$HOME/flutter/bin:$PATH"
flutter config --enable-web --no-analytics
flutter precache --web