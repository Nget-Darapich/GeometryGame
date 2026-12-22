# iOS and IPA on GitHub Actions

Owner: **CHHEANG HOKLENG** (DevOps). Decision **D9** in `docs/TEST.md`: build an IPA only if the team commits to iOS distribution.

## What runs on push to `main`

| Job | Runner | Artifact name | Files inside |
|-----|--------|---------------|--------------|
| **Build release APK** | Linux | `*-apk` | `app-release.apk` |
| **Build release IPA** | macOS | `*-ipa` | See below |

**Without Apple secrets:** the `*-ipa` artifact contains `geometry-game-ios-compile.zip` (`Runner.app`) plus `README-add-secrets-for-ipa.md`. That is **not** an installable `.ipa`.

**With Apple secrets:** the `*-ipa` artifact contains `build/ios/ipa/*.ipa` (installable after your distribution method).

Workflow: [`.github/workflows/flutter-ipa.yml`](../.github/workflows/flutter-ipa.yml) runs after [flutter-test.yml](../.github/workflows/flutter-test.yml) succeeds on push to `main`.

A real **IPA** for pupils needs Apple signing. Never commit certificates, passwords, or profiles to git.

## Local IPA (Mac with Xcode)

```bash
flutter pub get
open ios/Runner.xcworkspace   # set Team + Bundle ID in Signing
flutter build ipa --release
```

IPA path: `build/ios/ipa/*.ipa`

## Enable signed IPA on GitHub

Repository → **Settings** → **Secrets and variables** → **Actions** → **New repository secret**:

| Secret | Contents |
|--------|----------|
| `IOS_DISTRIBUTION_CERTIFICATE_BASE64` | Distribution `.p12` file, base64-encoded |
| `IOS_DISTRIBUTION_CERTIFICATE_PASSWORD` | Password for the `.p12` |
| `IOS_KEYCHAIN_PASSWORD` | Random string used only on the CI runner (not your Apple ID) |
| `IOS_PROVISIONING_PROFILE_BASE64` | Ad hoc or App Store provisioning profile, base64-encoded |

After all four exist, the **Build release IPA** job produces a real `*.ipa` in the `*-ipa` artifact (path in repo after build: `build/ios/ipa/*.ipa`).

Generate base64 on a Mac (do not commit output):

```bash
base64 -i YourDistribution.p12 | pbcopy
base64 -i YourProfile.mobileprovision | pbcopy
```

## Security

- Secrets live **only** on GitHub.
- The workflow does not print certificate or profile contents.
- Rotate certificates if they are ever exposed.