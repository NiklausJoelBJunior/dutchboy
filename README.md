# DutchBoy

DutchBoy is a Flutter app for community environmental action. It provides
screens for reporting local environmental issues, following reports, exploring
community activities, and learning about sustainability.

## Requirements

- Flutter SDK with Dart 3.14 or newer
- Android Studio or Android SDK command-line tools for Android builds
- An Android device with USB debugging enabled, or an Android emulator

Check the local Flutter and Android setup with:

```sh
flutter doctor
```

The devcontainer setup installs the Android SDK, platform tools, and Java 17.
If you are using an existing container after pulling these changes, run:

```sh
bash .devcontainer/setup.sh
flutter doctor --android-licenses
flutter doctor -v
```

Accept the Android SDK license prompts, then reopen the terminal if needed.

## Run the app

```sh
flutter pub get
flutter run
```

To run on a connected Android device, list available devices and select one:

```sh
flutter devices
flutter run -d <device-id>
```

## Build and install on Android

Build a standalone APK:

```sh
flutter build apk --release
```

The APK is created at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Install it on a connected device with Android Debug Bridge (ADB):

```sh
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

You can also copy the APK to an Android device and open it to install. Android
may ask you to allow installs from that source.

The current Android release build uses the default debug signing key for
testing and sideloading. Configure a private release keystore before publishing
to Google Play; never commit signing keys or passwords to this repository.

## Automatic Android builds

Every push triggers the **Build Android APK** GitHub Actions workflow. When it
finishes successfully, open the run under the repository's **Actions** tab and
download the `dutchboy-android-apk` artifact. Extract it to get
`app-release.apk`, then install it on an Android device as described above.

## Web

Run the web version locally:

```sh
flutter run -d chrome
```

Build static web files:

```sh
flutter build web
```

## App identity and icons

The app is displayed as **DutchBoy** on Android and as a web installable app.
The source logo is `Logo.png` in the repository root. Android launcher icons
and web/PWA icons are generated from it by:

```sh
python3 -m pip install Pillow
python3 tool/generate_icons.py
```

Commit the regenerated icon files along with any logo changes.
