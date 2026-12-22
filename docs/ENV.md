# Environment files (no secrets in git)

Owner: **CHHEANG HOKLENG** (DevOps). The Flutter app does **not** load these files yet unless the team adds `flutter_dotenv` or build scripts.

## Files (project root)

| File | In git? | Purpose |
|------|---------|---------|
| `.env.production.example` | Yes | Template for the team |
| `.env.production` | **No** (gitignored) | Your local production-style values |

Create or refresh local file:

```bash
cp .env.production.example .env.production
```

## What is in `.env.production` (local only)

| Section | Keys |
|---------|------|
| **.env** | `APP_ENV` |
| **GitHub** | `GITHUB_TOKEN` (optional; or use `gh auth login`) |
| **CI (checklist)** | Same names as GitHub Actions secrets for IPA (empty in `.example`) |

**Not in this file:** gicitc password and commit name/email → **`External Connection/secret/.env`**.

### Workflow secrets → where they live

GitHub Actions reads **`${{ secrets.* }}` only from the repository settings**, not from `.env.production`.

| GitHub secret name | Used in | Purpose |
|--------------------|---------|---------|
| `IOS_DISTRIBUTION_CERTIFICATE_BASE64` | `flutter-ipa.yml` | Apple distribution `.p12` (base64) |
| `IOS_DISTRIBUTION_CERTIFICATE_PASSWORD` | `flutter-ipa.yml` | `.p12` export password |
| `IOS_KEYCHAIN_PASSWORD` | `flutter-ipa.yml` | Temporary CI keychain password |
| `IOS_PROVISIONING_PROFILE_BASE64` | `flutter-ipa.yml` | Provisioning profile (base64) |

`flutter-test.yml` and `flutter-apk.yml` use **no** repository secrets today.

### Android (APK) today vs release

| Topic | Status |
|-------|--------|
| **T48 CI** | `flutter-apk.yml` runs `flutter build apk --release` with **no** GitHub secrets |
| **Signing** | `android/app/build.gradle.kts` uses the **debug** keystore for `release` until the team adds a release keystore |
| **Pupils / VPS** | For a real release APK (unknown apps + your own key), generate an **upload keystore**, store it safely, then add secrets (see below) and wire Gradle + workflow |

Planned GitHub secret names (checklist in `.env.production.example`; **not** used by CI yet):

| GitHub secret name | Purpose |
|--------------------|---------|
| `ANDROID_KEYSTORE_BASE64` | Release `.jks` / `.keystore` file, base64-encoded |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Key alias inside the keystore |
| `ANDROID_KEY_PASSWORD` | Key password (often same as keystore password) |

Create keystore once on a dev machine (do not commit the file):

```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
base64 -i upload-keystore.jks | pbcopy   # paste into GitHub secret ANDROID_KEYSTORE_BASE64
```

After secrets exist, DevOps still needs to update `build.gradle.kts` and `flutter-apk.yml` to decode the keystore and sign release builds (same pattern as iOS: secrets on GitHub only, not `.env` in the repo).

**DevOps workflow:** keep real values in **gitignored** `.env.production` if you want one local cheat sheet, then paste each value into **GitHub → Settings → Secrets and variables → Actions** (`docs/IOS_SIGNING_CI.md`). Do **not** commit filled-in values. Do **not** change workflows to load `.env` from the repo.

**Security tools:** `geometry_security/` (release checksums); keys in gitignored `geometry_security/vault/`.

## What must not go in git

- The file **`.env.production`** itself (ignored)
- Passwords inside **`.env.production.example`** (only empty keys in the template)

## CI (T48)

GitHub Actions does **not** read `.env.production` from the repo. Configure **Settings → Secrets and variables** instead.

## Optional later: Flutter reads config

- Non-secret flags: `flutter_dotenv` + asset, or `--dart-define`
- Secrets: never ship inside the APK/IPA; use a backend or CI-only secrets