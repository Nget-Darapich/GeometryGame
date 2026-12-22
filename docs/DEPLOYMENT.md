# Deployment plan: Flutter application

Proposed by KEO CHANPONLORK, 2026-11-30.

## Approach

- We use **Flutter** to develop one application for both **Android** and **iOS**.
- **Android:** build an `.apk` file and distribute it through our own download website.
- **iOS:** build an `.ipa` file and distribute it with an Apple-supported signing and installation method.
- We do **not** publish the application on the Google Play Store or the Apple App Store.
- We host the application files on our **VPS** with **Nginx**.
- If the application needs login, a database, APIs or file storage, we deploy those backend services on the same VPS.

## Build commands

```bash
flutter build apk --release        # Android: build/app/outputs/flutter-apk/app-release.apk
flutter build ipa --release        # iOS (on a Mac with Xcode): build/ios/ipa/*.ipa
```

## Continuous integration (GitHub Actions)

Plan task **Set up the automatic APK build on GitHub** (gicitc **T48**, owner **CHHEANG HOKLENG**).

| Trigger | What runs |
|---------|-----------|
| Pull request to `main` | `flutter pub get`, `flutter test` |
| Push to `main` | Same tests, then `flutter build apk --release` and upload **`app-release.apk`** as a workflow artifact |

Workflow files (separate pipelines):

| File | Purpose |
|------|---------|
| [`.github/workflows/flutter-test.yml`](../.github/workflows/flutter-test.yml) | `flutter test` on PR and push |
| [`.github/workflows/flutter-apk.yml`](../.github/workflows/flutter-apk.yml) | Release APK after test passes on `main` |
| [`.github/workflows/flutter-ipa.yml`](../.github/workflows/flutter-ipa.yml) | Release IPA / iOS compile after test passes on `main` |

Download builds: GitHub → **Actions** → **Flutter build APK** or **Flutter build IPA** → **Artifacts**.

| Artifact | Meaning |
|----------|---------|
| `*-apk` | Release Android APK (T48) |
| `*-ipa` | Signed `*.ipa` when Apple secrets are set; otherwise iOS compile zip + readme (see [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md)) |

Android release signing: CI still uses the debug keystore in `android/app/build.gradle.kts` until the team adds a keystore via **GitHub secrets**. iOS: see [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md). See **Points to check before the release** below.

## Points to check before the release

- **iOS needs a Mac with Xcode** to build and sign the `.ipa`.
- **iOS installation outside the App Store** is limited by Apple. Ad hoc distribution needs a paid Apple Developer Program account and each iPhone's device ID registered in advance (a limited number of devices per year). Signing with a free Apple ID through Xcode works only for devices connected to the Mac, and the app stops opening after 7 days. We must choose one before the release and test it on a real iPhone.
- **Android:** users must allow "Install unknown apps" for their browser; the download page should explain this step. Sign the `.apk` with our own release key and keep the key safe (not in this repository).
- **Download site:** serve it over HTTPS (for example Let's Encrypt with Nginx), and publish the version number and a SHA-256 checksum next to each file.
- **Backend:** only if the game needs it (for example saved progress across phones or a leaderboard). The core game can work offline on the phone.

## Owner

Deployment of the demo: CHHEANG HOKLENG (plan task, 2027-01-26 to 2027-02-01).
