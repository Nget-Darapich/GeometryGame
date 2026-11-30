# Geometry Game

A multi-level mobile game for pupils and students, in Khmer and English. Each level shows an object (a teddy bear, a globe, …) and its size; the player enters the right dimensions (width and height, or a radius) so that the box fits the object, and passes the level. The idea follows GeoGebra Geometry.

Code-Corp · Final Year Project Team · IT Project Management (I5, 2026-2027 Semester 1) · GIC, ITC

## Team

| Member | Role |
|---|---|
| KEO CHANPONLORK | Project manager |
| ANG PANHA | Developer |
| CHHEANG HOKLENG | Developer |
| KUOCH CHYHANG | Developer |
| NGET DARAPICH | Developer |

## Technology

- **App:** Flutter (Dart), one code base for Android and iOS.
- **Distribution:** Android `.apk` and iOS `.ipa` from our own download page; no Google Play or App Store listing. See [docs/deployment-plan.md](docs/deployment-plan.md).
- **Server:** our VPS with Nginx, for the download page and any backend (login, database, APIs, file storage) if the game needs one.

## Documents

- [PLAN.md](PLAN.md): the project plan (exported from gicitc.com; the site's plan is the one the weekly check reads).
- [docs/deployment-plan.md](docs/deployment-plan.md): how we build and distribute the app.
- [docs/meetings/](docs/meetings/): meeting notes.

## Getting started

1. Install Flutter (stable channel) and run `flutter doctor`.
2. Clone this repository and run `flutter pub get` once the Flutter project is added.
3. Work on a branch per task and open a pull request into `main`.
