#!/bin/bash
set -euo pipefail

export ANDROID_HOME=/usr/lib/android-sdk
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH="$HOME/flutter/bin:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"

sudo apt-get update
sudo apt-get install -y \
  curl \
  git \
  unzip \
  xz-utils \
  openjdk-17-jdk \
  google-android-cmdline-tools-19.0-installer \
  google-android-platform-tools-installer \
  google-android-platform-36-installer \
  google-android-build-tools-36.0.0-installer

if [[ ! -d "$HOME/flutter" ]]; then
  git clone --depth 1 https://github.com/flutter/flutter.git -b stable "$HOME/flutter"
fi

flutter config --android-sdk "$ANDROID_HOME" --enable-web --no-analytics
flutter precache --web --android