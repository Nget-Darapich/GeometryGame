# Environment Configuration and Secrets Management

| Field | Value |
|-------|--------|
| **Project** | Geometry Game (GiftFit) |
| **Document** | Environment files, GitHub Actions secrets, and security rules |
| **Owner** | CHHEANG HOKLENG (DevOps) |
| **Last updated** | 2026-12-22 |
| **Related** | [DEPLOYMENT.md](DEPLOYMENT.md), [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md), [`.env.production.example`](../../.env.production.example) |

## 1. Purpose

This document defines which configuration files exist in the repository, how signing credentials are named for continuous integration, and what must **never** be committed to git. It supports course task **T48** (automatic APK build on GitHub) and future release signing.

The Flutter application does **not** load `.env.production` at runtime unless the team later adds a package such as `flutter_dotenv`. Values described here apply to **DevOps configuration and CI**, not to runtime secrets inside the APK or IPA.

## 2. Files in the repository root

| File | Committed to git? | Role |
|------|-------------------|------|
| `.env.production.example` | Yes | Template listing variable **names** only; all secret values empty |
| `.env.production` | **No** (listed in `.gitignore`) | Local DevOps configuration (created from the example template) |

Local file creation:

```bash
cp .env.production.example .env.production
```

## 3. Variables in `.env.production` (local, gitignored)

| Group | Variable | Purpose |
|-------|----------|---------|
| Runtime | `APP_ENV` | Label for environment (for example `production`) |
| Developer machine | `GITHUB_TOKEN` | Optional personal access token for git/GitHub CLI; may be omitted if using `gh auth login` |
| Android CI (planned) | `ANDROID_KEYSTORE_BASE64` | Base64-encoded upload keystore (`.jks`) |
| Android CI (planned) | `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| Android CI (planned) | `ANDROID_KEY_ALIAS` | Key alias inside the keystore |
| Android CI (planned) | `ANDROID_KEY_PASSWORD` | Key password |
| iOS CI (optional) | `IOS_DISTRIBUTION_CERTIFICATE_BASE64` | Apple distribution certificate (`.p12`), base64 |
| iOS CI (optional) | `IOS_DISTRIBUTION_CERTIFICATE_PASSWORD` | Export password for the `.p12` |
| iOS CI (optional) | `IOS_KEYCHAIN_PASSWORD` | Random password for the temporary CI keychain (not the Apple ID password) |
| iOS CI (optional) | `IOS_PROVISIONING_PROFILE_BASE64` | Provisioning profile, base64 |

Course login credentials and git commit identity for local push scripts are kept **outside this repository** in a separate local folder and are **not** part of `.env.production`.

## 4. GitHub Actions secrets

GitHub Actions reads **`${{ secrets.NAME }}`** only from **Settings → Secrets and variables → Actions**. Workflows do **not** load `.env.production` from the checkout.

### 4.1 Workflows without repository secrets (current)

| Workflow | Secrets used |
|----------|----------------|
| `flutter-test.yml` | None |
| `flutter-apk.yml` | None |

The release APK on CI is signed with the **debug** keystore configured in `android/app/build.gradle.kts` until release signing is implemented.

### 4.2 iOS workflow (optional)

Used by `flutter-ipa.yml` when all four secrets below are set. Procedure: [IOS_SIGNING_CI.md](IOS_SIGNING_CI.md).

| Secret name | Purpose |
|-------------|---------|
| `IOS_DISTRIBUTION_CERTIFICATE_BASE64` | Distribution `.p12`, base64-encoded |
| `IOS_DISTRIBUTION_CERTIFICATE_PASSWORD` | `.p12` export password |
| `IOS_KEYCHAIN_PASSWORD` | Temporary runner keychain password |
| `IOS_PROVISIONING_PROFILE_BASE64` | Provisioning profile, base64-encoded |

### 4.3 Android release signing (planned)

These names match `.env.production.example`. Setting them in GitHub **alone** does not change CI output until `android/app/build.gradle.kts` and `flutter-apk.yml` decode the keystore and apply a release `signingConfig` (same pattern as iOS: secrets on GitHub only).

| Secret name | Purpose |
|-------------|---------|
| `ANDROID_KEYSTORE_BASE64` | Upload keystore file, base64-encoded (single line) |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Key alias (for example `upload`) |
| `ANDROID_KEY_PASSWORD` | Key password |

Keystore generation on a development workstation:

```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
base64 -i upload-keystore.jks | pbcopy
```

Store the `.jks` in gitignored `geometry_security/vault/` locally. Paste the base64 string into `ANDROID_KEYSTORE_BASE64` in GitHub Secrets.

## 5. Version control policy

| Item | Policy |
|------|--------|
| `.env.production` with real values | Excluded from version control |
| Keystores (`.jks`, `.keystore`), Apple `.p12`, provisioning profiles | Excluded from version control |
| Passwords, tokens, and live base64 credential blobs in source | Excluded from version control |
| `.env.production.example` | Committed with empty secret fields; comments describe format only |
| CI workflows | Secrets referenced via GitHub Actions only; no secret values in logs |

## 6. Integrity tooling

| Path | Role |
|------|------|
| `geometry_security/` | Python utilities for release checksums (stdlib only) |
| `geometry_security/vault/` | Gitignored; local keystores and signing material |

## 7. Optional future: Flutter runtime configuration

Non-secret flags may later use `--dart-define` or a non-secret asset file. **Secrets must not** be compiled into mobile binaries; use a backend or CI-only storage for sensitive values.