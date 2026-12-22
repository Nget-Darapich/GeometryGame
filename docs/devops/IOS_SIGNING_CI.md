# iOS Build and Code Signing on GitHub Actions

| Field | Value |
|-------|--------|
| **Project** | Geometry Game (GiftFit) |
| **Document** | IPA builds on CI, Apple signing secrets, and security |
| **Owner** | CHHEANG HOKLENG (DevOps) |
| **Last updated** | 2026-12-22 |
| **Related** | [DEPLOYMENT.md](DEPLOYMENT.md), [ENV.md](ENV.md), [TEST.md](../TEST.md) (decision **D9**, release check **R-02**) |

## 1. Purpose

This document explains how the **Flutter build IPA** workflow behaves on GitHub Actions, when a downloadable `.ipa` is produced, and how to configure Apple code-signing secrets. An iPhone release is **optional** for the project (**decision D9** in [TEST.md](../TEST.md)).

## 2. CI jobs after a successful test on `main`

| Workflow | Runner | Primary output |
|----------|--------|----------------|
| [flutter-apk.yml](../../.github/workflows/flutter-apk.yml) | Linux (`ubuntu-latest`) | Release APK artifact |
| [flutter-ipa.yml](../../.github/workflows/flutter-ipa.yml) | macOS (`macos-latest`) | IPA or unsigned iOS compile bundle |

Both build workflows run only after [flutter-test.yml](../../.github/workflows/flutter-test.yml) completes with **success** on a **push** to `main`. They checkout the same commit that passed tests.

## 3. IPA artifact behaviour

| Condition | Artifact name pattern | Artifact contents |
|-----------|----------------------|-----------------------------------|
| **Apple secrets not configured** | `geometry-game-<run>-ipa` | `geometry-game-ios-compile.zip` (unsigned `Runner.app`) and `README-add-secrets-for-ipa.md` — **not** installable as a standard `.ipa` on a device |
| **All four Apple secrets configured** | `geometry-game-<run>-ipa` | `build/ios/ipa/*.ipa` inside the archive — installable according to the chosen Apple distribution method |

Download path: GitHub **Actions** → **Flutter build IPA** → successful run → **Artifacts**.

## 4. Local IPA build (macOS)

For signing tests on a developer Mac:

```bash
flutter pub get
open ios/Runner.xcworkspace
```

In Xcode, set **Team** and **Bundle Identifier** under Signing & Capabilities, then:

```bash
flutter build ipa --release
```

Output directory: `build/ios/ipa/*.ipa`.

## 5. Configure signed IPA on GitHub Actions

### 5.1 Required repository secrets

Add each secret under **Settings → Secrets and variables → Actions → New repository secret**. Names must match exactly.

| Secret name | Value |
|-------------|--------|
| `IOS_DISTRIBUTION_CERTIFICATE_BASE64` | Apple **iOS Distribution** certificate exported as `.p12`, **base64-encoded** (single line) |
| `IOS_DISTRIBUTION_CERTIFICATE_PASSWORD` | Password used when exporting the `.p12` |
| `IOS_KEYCHAIN_PASSWORD` | Random string for the ephemeral keychain on the runner (**not** the Apple ID password) |
| `IOS_PROVISIONING_PROFILE_BASE64` | Distribution provisioning profile (adhoc or App Store), **base64-encoded** |

Variable names are also listed in [ENV.md](ENV.md) and [`.env.production.example`](../../.env.production.example).

### 5.2 Encoding on macOS

Base64 encoding is performed on macOS; outputs are entered into GitHub Secrets and are not stored in the repository.

```bash
base64 -i YourDistribution.p12 | pbcopy
base64 -i YourProfile.mobileprovision | pbcopy
```

Paste into the corresponding GitHub secret fields.

### 5.3 Out of scope for this workflow

App Store Connect API keys (`.p8`) are **not** used by `flutter-ipa.yml`. They are separate from code-signing credentials for `flutter build ipa`.

## 6. Distribution outside the App Store

Apple limits installation of applications distributed outside the App Store. The project selects a supported approach (for example ad hoc distribution with registered device identifiers, TestFlight, or an organisation programme) in line with release check **R-02** in [TEST.md](../TEST.md). Android distribution via APK is the primary release path in [PLAN.md](../../PLAN.md).

## 7. Security

| Rule | Rationale |
|------|-----------|
| Certificates, profiles, and passwords are stored **only** in GitHub Secrets or secure local storage | Prevents credential exposure in version control |
| Workflows must not echo secret values in logs | Reduces exposure in CI output |
| Revoke and re-issue Apple credentials if exposure is suspected | Standard incident response |