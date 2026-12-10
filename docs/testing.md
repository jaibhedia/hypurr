# Testing Hypurr

## Automated checks

Run these from the repository root with Flutter installed. The tests use in-memory streams to check the price screen and simulate a server disconnect. They run without a phone, emulator, or connection to Hyperliquid. Dependency downloads may need internet access.

```sh
flutter pub get
flutter analyze
flutter test
```

## Android phone

### Install a build from GitHub Actions

Once the repository is on GitHub, a maintainer with write access can open **Actions → Flutter checks → Run workflow** on `main`. Download and unzip the successful run’s **hypurr-android-debug** artifact. GitHub requires sign-in to download workflow artifacts, and this artifact expires after seven days. Send `app-debug.apk` to a tester or open it directly on your Android phone. Allow installation from the app opening the APK if Android prompts you. [GitHub artifact download guide](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/download-workflow-artifacts)

To install by USB, enable **Developer options → USB debugging**, plug in the phone, and accept the debugging prompt. Run the following with Android platform tools on `PATH`.

```sh
adb devices
adb install -r /path/to/app-debug.apk
```

On macOS, `adb` from an existing SDK is usually at `$HOME/Library/Android/sdk/platform-tools/adb`. You can also install just [Android platform tools](https://developer.android.com/tools/releases/platform-tools). The APK can be installed without Flutter or the rest of the Android SDK on your computer.

### Build and debug locally over USB

Install Flutter, JDK 17 and the Android SDK command-line tools. The SDK can live on an external drive. For Flutter 3.41.9, install `platform-tools`, `platforms;android-36`, `build-tools;36.0.0` and `ndk;28.2.13676358` with `sdkmanager`. The Flutter build also downloads Gradle and Maven dependencies. You can skip the emulator and its system images. [Android SDK command-line tool](https://developer.android.com/tools/sdkmanager)

```sh
flutter config --android-sdk /path/to/android-sdk
flutter config --jdk-dir /path/to/jdk-17
flutter doctor --android-licenses
flutter pub get
flutter devices
flutter run -d <android-device-id>
```

For a local APK, run `flutter build apk --debug` and find it at `build/app/outputs/flutter-apk/app-debug.apk`. The pinned Flutter SDK targets Android 7.0 (API 24) and newer devices. [Flutter 3.41.9 Android defaults](https://github.com/flutter/flutter/blob/3.41.9/packages/flutter_tools/lib/src/android/gradle_utils.dart)

## iPhone

### Preview in Safari using a Mac or PC that has Flutter

Connect the computer and phone to the same trusted Wi-Fi network. Run the web target, then open `http://<computer-lan-ip>:8080` in Safari. This lets you check the UI, price feed and touch scrolling without a native build.

```sh
flutter pub get
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

### Install the native iOS app

Use full Xcode with iOS platform support on a Mac. You can skip simulator runtimes. Connect and trust the phone, then turn on **Settings → Privacy & Security → Developer Mode**. From the repo root, run `flutter pub get` and open `ios/Runner.xcworkspace`. In the **Runner** target’s **Signing & Capabilities** tab, enable automatic signing and select your Apple Personal Team or your project’s team. Set a unique bundle identifier if Xcode cannot sign `com.example.hypurr`. Keep any personal signing changes local.

```sh
flutter devices
flutter run -d <iphone-device-id>
```

A free Apple account can sign a local device build. If another maintainer can produce a signed build with a paid Apple Developer team, they can distribute it through TestFlight and you can install it on the phone without Xcode on your Mac. [Flutter iOS device setup](https://docs.flutter.dev/platform-integration/ios/setup), [Apple account types](https://developer.apple.com/help/account/basics/about-your-developer-account/), [TestFlight](https://developer.apple.com/testflight/)

## Manual smoke test

1. Launch Hypurr on an internet-connected device. The connecting indicator should give way to price cards.
2. Check that BTC and ETH appear first and prices update while the screen is open.
3. Switch light and dark appearance and check that the list stays readable. Scroll through the list.
4. Briefly disconnect and reconnect the device, then check that updates resume. If updates stop, record the target, app version and logs in a bug report.
