# Requirements and user stories: Geometry Game

Plan task T3 · Owner: KEO CHANPONLORK · Draft 2026-11-30, to be checked by the team and the teacher before the "Proposal approved" milestone (2026-12-02).

## 1. The idea

A multi-level mobile game (Flutter, Android and iOS) for pupils and students who want to prepare a present for a friend's birthday. Each level shows a present (a teddy bear, a globe, …), its size and the space it needs. The player enters the dimensions of the box so that the present fits, and the present goes into the 3D box. The game follows the idea of GeoGebra Geometry and teaches the area and volume formulas in Khmer and English.

The game has two parts:
- **Area (2D):** the player makes the bottom of the box: length × width, or radius × radius × 3.14 (cm²).
- **Volume (3D):** the player also enters the height: length × width × height, or radius × radius × 3.14 × height (cm³).

Examples from the project page:

| Present | Area needed | Box | Player enters | Formula (Khmer) | Check |
|---|---|---|---|---|---|
| Teddy bear | 15 cm² | Rectangular box | length 5 cm, width 3 cm | បណ្ដោយ × ទទឹង | 5 × 3 = 15 ✔ |
| Globe | 19.625 cm² | Round box (cylinder) | radius 2.5 cm | កាំ × កាំ × ៣,១៤ | 2.5 × 2.5 × 3.14 = 19.625 ✔ |

Examples with the height (volume levels):

| Present | Size of the present | Space needed | Player enters | Check |
|---|---|---|---|---|
| Teddy bear | 5 cm long, 3 cm wide, 4 cm tall | 60 cm³ | length 5, width 3, height 4 | 5 × 3 × 4 = 60 ✔ |
| Globe | 5 cm wide (radius 2.5), 6 cm tall | 117.75 cm³ | radius 2.5, height 6 | 2.5 × 2.5 × 3.14 × 6 = 117.75 ✔ |

The volume alone is not enough: a box of 60 × 1 × 1 is also 60 cm³, but the bear does not fit in it. So the box must be **at least as big as the present on each side** and have the right volume.
## 2. Users

- **Pupil** (primary school): learns the formulas, needs simple words, big buttons and hints.
- **Student** (secondary school): wants harder levels and a score.
- **Teacher** (secondary user): shows the game in class; may want to see which levels are hard.

## 3. User stories

Priority: **M** must have (needed for the release), **S** should have, **C** could have (only if time allows).

### Playing a level

| ID | Story | Priority |
|---|---|---|
| US-01 | As a player, I want to see the present and the area it needs, so that I know what box to make. | M |
| US-02 | As a player, I want to enter the length and width of a rectangular box, so that its area fits the present. | M |
| US-03 | As a player, I want to enter the radius of a round box, so that its area fits a round present. | M |
| US-04 | As a player, I want to see the formula with my numbers and the result (for example 5 × 3 = 15 cm²), so that I learn how the area is calculated. | M |
| US-05 | As a player, I want to see the present go into the box when my answer is right, so that I know I passed the level. | M |
| US-06 | As a player, I want to be told what is wrong when the box is too small or too big, so that I can try again. | M |
| US-07 | As a player, I want a hint after two wrong answers, so that I don't get stuck. | S |
| US-08 | As a student, I want levels where I also enter the height of a rectangular box (length × width × height), so that I practise volume. | M |
| US-08b | As a student, I want levels with a round box where I enter the radius and the height (radius × radius × 3.14 × height), so that I practise the volume of a cylinder. | M |
| US-08c | As a player, I want to see the box in 3D grow as I change the height, so that I understand what the height does. | S |

### Progress

| ID | Story | Priority |
|---|---|---|
| US-09 | As a player, I want to choose a level from a level map, and the next level opens when I pass one, so that I see my progress. | M |
| US-10 | As a player, I want to get 1 to 3 stars per level (fewer tries means more stars), so that I want to play again and do better. | S |
| US-11 | As a player, I want my progress saved on my phone, so that I continue where I stopped. | M |

### Language and help

| ID | Story | Priority |
|---|---|---|
| US-12 | As a Cambodian pupil, I want the game in Khmer, with Khmer numerals as an option, so that I understand everything. | M |
| US-13 | As a player, I want to switch between Khmer and English, so that I can also practise English maths words. | M |
| US-14 | As a new player, I want a short tutorial in the first level, so that I know how to play. | S |
| US-15 | As a player, I want to turn sounds on and off. | C |

### Getting the app

| ID | Story | Priority |
|---|---|---|
| US-16 | As an Android user, I want to download the `.apk` from our website and install it with simple instructions. | M |
| US-17 | As an iPhone user, I want to install the `.ipa` with the method on our website. | S |
| US-18 | As a teacher, I want to see how many tries players need per level, so that I know which formulas are hard. | C (needs the backend) |

## 4. Acceptance criteria for the main stories

**US-02 / US-03 / US-06 (the answer check)**
- Inputs accept numbers with a decimal point or comma (2.5 or 2,5), in cm, greater than 0.
- Rectangle: area = length × width. Circle: area = radius × radius × 3.14 (π is 3.14, as taught in school).
- The answer is right when the area equals the area needed, allowing a rounding difference of 0.01 cm².
- When the area is smaller: "The box is too small", and when bigger: "The box is too big"; the player can try again at once.
- When the answer is right: the formula with the player's numbers is shown, then the animation of the present going into the box.

**US-08 / US-08b (volume levels)**
- The level shows the size of the present (its height, and its length and width or its radius) and the volume it needs.
- Rectangular box: volume = length × width × height. Round box: volume = radius × radius × 3.14 × height.
- The answer is right when the volume equals the volume needed (rounding difference of 0.01 cm³) **and** each side of the box is at least the size of the present.
- When the volume is right but a side is too short: "The present does not fit: the box is too narrow" (or "too low").

**US-09 / US-11 (levels and progress)**
- Level 1 is open at the first start; each passed level opens the next one.
- Progress and stars stay after closing the app and restarting the phone.

**US-12 / US-13 (languages)**
- Every text on screen exists in Khmer and English; the switch takes effect at once, without restarting.

## 5. Levels (first version)

| Levels | Box | What the player enters | Formula | Unit |
|---|---|---|---|---|
| 1–4 | Rectangle bottom | length and width (whole numbers first, then decimals) | length × width | cm² |
| 5–8 | Circle bottom | radius | radius × radius × 3.14 | cm² |
| 9–12 | Rectangular box | length, width and height | length × width × height | cm³ |
| 13–15 | Round box (cylinder) | radius and height | radius × radius × 3.14 × height | cm³ |

Pupils learn the bottom of the box (2D) first, then add the height (3D). The exact presents, sizes and answers of each level are designed in the Design phase (owner: NGET DARAPICH) and checked by a second member.

## 6. Non-functional requirements

- **Platforms:** Android 8 and newer; iOS 13 and newer.
- **Offline:** the whole game works without internet; only the download and the optional backend need it.
- **Performance:** a level opens in under 2 seconds on a mid-range Android phone.
- **Ease of use:** buttons at least 48 × 48 dp, a number keypad for inputs, readable Khmer font.
- **Privacy:** no account and no personal data are needed to play.
- **Size:** the `.apk` stays under 50 MB.

## 7. Out of scope

- Google Play Store and Apple App Store listing.
- Multiplayer and chat.
- Accounts and login (unless the team later decides to build the teacher statistics in US-18).

## 8. Open questions for the team and the teacher

1. Do we keep π = 3.14, as in the project page, for all circle levels?
2. The team plans area and volume levels (levels 1–15). Is this the level the teacher expects, and for which school grade?
3. Do we need the backend at all for the first release (US-18)?
4. iOS: which installation method (see `deployment-plan.md`)?
