# Deployment and Continuous Integration

| Field | Value |
|-------|--------|
| **Project** | Geometry Game (GiftFit) |
| **Document** | Deployment strategy, CI/CD, and release distribution |
| **Owner** | CHHEANG HOKLENG (DevOps) |
| **Last updated** | 2026-12-22 |
| **Related** | [ENV.md](ENV.md), [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md), [TEST.md](../TEST.md), [PLAN.md](../../PLAN.md) |

## 1. Purpose

This document describes how the Geometry Game is built, verified, and prepared for distribution. It covers local release builds, GitHub Actions (course task **T48**: automatic APK build on GitHub; **PLAN.md** task **T17**), workflow artifacts, and the planned public download site on the team VPS.

## 2. Deployment strategy

| Platform | Build output | Distribution |
|----------|--------------|--------------|
| **Android** | Release APK (`.apk`) | Team download website on a **VPS** served by **Nginx** over HTTPS (planned; see section 6) |
| **iOS** | Release IPA (`.ipa`) | Apple-supported method only if the team commits to an iPhone build (**decision D9** in [TEST.md](../TEST.md)) |

Additional principles:

- The application is **not** published on Google Play or the Apple App Store.
- The core game is **offline** on the device; backend services on the VPS are optional and only required if login, APIs, or shared storage are added later.
- Release files published for pupils must include the **version number** and a **SHA-256** checksum on the download page.

## 3. Local release builds

Developers with Flutter and platform toolchains installed may produce release builds locally:

```bash
flutter pub get
flutter build apk --release    # Android → build/app/outputs/flutter-apk/app-release.apk
flutter build ipa --release    # iOS on macOS with Xcode → build/ios/ipa/*.ipa
```

Android builds use **Java 17** and the versions in `android/gradle/wrapper/gradle-wrapper.properties` and `android/settings.gradle.kts`. iOS signing is configured in Xcode (`ios/Runner.xcworkspace`).

## 4. Continuous integration (GitHub Actions)

### 4.1 Task and scope

| Item | Detail |
|------|--------|
| **Course / plan task** | Automatic APK build on GitHub (**gicitc T48**; **PLAN.md T17**) |
| **Owner** | CHHEANG HOKLENG (DevOps) |
| **Runner** | `ubuntu-latest` for tests and APK; `macos-latest` for IPA |
| **Flutter channel** | `stable` (toolchain on the runner) |
| **Java (Android)** | 17 (Temurin) |

### 4.2 Workflow files

| Workflow file | Job name | Trigger |
|---------------|----------|---------|
| [`.github/workflows/flutter-test.yml`](../../.github/workflows/flutter-test.yml) | Flutter test | Pull request to `main`; push to `main` |
| [`.github/workflows/flutter-apk.yml`](../../.github/workflows/flutter-apk.yml) | Flutter build APK | After **Flutter test** completes **successfully** on a **push** to `main` only |
| [`.github/workflows/flutter-ipa.yml`](../../.github/workflows/flutter-ipa.yml) | Flutter build IPA | Same as APK workflow |

### 4.3 Pipeline behaviour

1. **Pull request to `main`:** `flutter pub get`, then `flutter test`. No APK or IPA is produced.
2. **Push to `main`:** the test workflow runs first. If it succeeds, the APK and IPA workflows run in parallel (each checks out the commit that passed tests).
3. **Failed tests** block release builds (`workflow_run` requires `conclusion == success`).

This satisfies release check **R-01** in [TEST.md](../TEST.md): the APK used for verification must come from the automatic GitHub build.

### 4.4 Downloading build artifacts

1. Open the repository on GitHub → **Actions**.
2. Select **Flutter build APK** or **Flutter build IPA**.
3. Open a successful run on `main`.
4. Under **Artifacts**, download the named archive.

| Artifact name pattern | Contents |
|----------------------|----------|
| `geometry-game-<run>-apk` | `app-release.apk` (retention: 30 days, as configured in the workflow) |
| `geometry-game-<run>-ipa` | Signed `*.ipa` when Apple secrets are configured; otherwise an iOS compile bundle and readme (see [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md)) |

### 4.5 Signing on CI (current state)

| Platform | CI signing today | Notes |
|----------|------------------|--------|
| **Android** | Debug keystore for `release` | Defined in `android/app/build.gradle.kts` until release keystore and GitHub secrets are wired ([ENV.md](ENV.md)) |
| **iOS** | Unsigned compile unless four Apple secrets are set | [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md) |

Repository secrets are stored only in **GitHub → Settings → Secrets and variables → Actions**. They are **not** read from committed `.env` files in the repository.

## 5. Integrity checks (optional, DevOps)

Before publishing an APK on the VPS, the team may record a SHA-256 hash using tools in `geometry_security/` (for example `geometry_release_integrity.py`). Keystore files belong in gitignored `geometry_security/vault/` and must never be committed.

## 6. Public download website (planned)

| Item | Detail |
|------|--------|
| **PLAN.md task** | Set up the download website on the VPS (Nginx) — **T42** |
| **Owner** | CHHEANG HOKLENG |
| **Planned window** | 2027-01-19 to 2027-01-21 (see [PLAN.md](../../PLAN.md)) |
| **Publish links** | KEO CHANPONLORK updates gicitc.com and release links (**T44**) |

The VPS site will serve HTTPS (for example Let’s Encrypt), host the release APK (and IPA if applicable), and display version and checksum. GitHub Actions remains the **build** pipeline; the VPS is the **pupil-facing download** channel.

## 7. Pre-release checklist

| Topic | Requirement |
|-------|-------------|
| **Android install** | Pupils enable installation from unknown sources for their browser; the download page documents the steps. |
| **Android signing** | Production APKs use a team upload keystore; keys are stored outside the repository and in GitHub Secrets when CI signing is enabled. |
| **iOS** | Building and signing require macOS and Xcode; distribution outside the App Store is subject to Apple programme limits (adhoc, TestFlight, or short-lived development installs). The team must decide before relying on **R-02** ([TEST.md](../TEST.md)). |
| **HTTPS** | Public download pages use TLS. |
| **Versioning** | App version matches the published release label (**R-04**). |