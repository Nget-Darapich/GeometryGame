# Requirements and user stories: Geometry Game

Plan task T3 · Owner: KEO CHANPONLORK · Updated 2026-12-24 (volume in levels 9–15), first version 2026-11-30 after talking with the teacher, to be approved at the "Proposal approved" milestone (2026-12-02).

## 1. The idea

A multi-level mobile game (Flutter, Android and iOS), in Khmer and English, for pupils and students who want to prepare a present for a friend's birthday. Each level shows a present (a teddy bear, a globe, …) and the **surface** it has. The player must find **how big the wrapping paper must be**: they enter the size of the paper (length and width, or a radius), and if the paper is the right size the present is wrapped and goes into its box. The game teaches the area and surface formulas, and follows the idea of GeoGebra Geometry.

Examples from the project page (the orange shapes are the paper):

| Present | Surface of the present | Paper | Player enters | Formula (Khmer) | Check |
|---|---|---|---|---|---|
| Teddy bear | 15 cm² | Rectangle | length 5 cm, width 3 cm | បណ្ដោយ × ទទឹង | 5 × 3 = 15 ✔ |
| Globe | 19.625 cm² | Circle | radius 2.5 cm | កាំ × កាំ × ៣,១៤ | 2.5 × 2.5 × 3.14 = 19.625 ✔ |

In the harder levels the game shows the **volume** of a gift box. The player first finds the sizes of the box (length, width and **height**, or radius and height), then its **total surface area**: the card paper needed to make it.

| Box | Volume shown | Size | Surface (card paper needed) |
|---|---|---|---|
| Rectangular box | 60 cm³ | 5 × 4 × 3 cm | 2 × (5 × 4 + 5 × 3 + 4 × 3) = 94 cm² |
| Round box (cylinder) | 62.8 cm³ | radius 2 cm, height 5 cm | 2 × 3.14 × 2 × 2 + 2 × 3.14 × 2 × 5 = 87.92 cm² |

## 2. Users

- **Pupil** (primary school): learns the formulas, needs simple words, big buttons and hints.
- **Student** (secondary school): wants harder levels and a score.
- **Teacher** (secondary user): shows the game in class; may want to see which levels are hard.

## 3. User stories

Priority: **M** must have (needed for the release), **S** should have, **C** could have (only if time allows).

### Playing a level

| ID | Story | Priority |
|---|---|---|
| US-01 | As a player, I want to see the present and its surface, so that I know how much paper I need. | M |
| US-02 | As a player, I want to enter the length and width of a rectangular paper, so that it covers the present. | M |
| US-03 | As a player, I want to enter the radius of a round paper, so that it covers a round present. | M |
| US-04 | As a player, I want to see the formula with my numbers and the result (for example 5 × 3 = 15 cm²), so that I learn how the area is calculated. | M |
| US-05 | As a player, I want to see the present wrapped and put in its box when my paper is right, so that I know I passed the level. | M |
| US-06 | As a player, I want to be told when my paper is too small or too big, so that I can try again. | M |
| US-07 | As a player, I want a hint after two wrong answers, so that I don't get stuck. | S |
| US-08 | As a student, I want levels where I see the volume of a box and must find its length, width and height, then its total surface, so that I practise the volume and the surface of a box. | M |
| US-09 | As a student, I want the same levels with a round box (radius and height), so that I practise the volume and the surface of a cylinder. | M |
| US-10 | As a player, I want to see the box unfold into its flat paper (its net), so that I understand where the surface formula comes from. | S |

### Progress

| ID | Story | Priority |
|---|---|---|
| US-11 | As a player, I want to choose a level from a level map, and the next level opens when I pass one, so that I see my progress. | M |
| US-12 | As a player, I want to get 1 to 3 stars per level (fewer tries means more stars), so that I want to play again and do better. | S |
| US-13 | As a player, I want my progress saved on my phone, so that I continue where I stopped. | M |

### Language and help

| ID | Story | Priority |
|---|---|---|
| US-14 | As a Cambodian pupil, I want the game in Khmer, with Khmer numerals as an option, so that I understand everything. | M |
| US-15 | As a player, I want to switch between Khmer and English, so that I can also practise English maths words. | M |
| US-16 | As a new player, I want a short tutorial in the first level, so that I know how to play. | S |
| US-17 | As a player, I want to turn sounds on and off. | C |

### Getting the app

| ID | Story | Priority |
|---|---|---|
| US-18 | As an Android user, I want to download the `.apk` from our website and install it with simple instructions. | M |
| US-19 | As an iPhone user, I want to install the `.ipa` with the method on our website. | S |
| US-20 | As a teacher, I want to see how many tries players need per level, so that I know which formulas are hard. | C (needs a backend) |

## 4. Acceptance criteria for the main stories

**US-02 / US-03 / US-06 (the paper check)**
- Inputs accept numbers with a decimal point or comma (2.5 or 2,5), in cm, greater than 0.
- Rectangular paper: area = length × width. Round paper: area = radius × radius × 3.14 (π is 3.14, as taught in school).
- The paper is right when its area equals the surface of the present, allowing a rounding difference of 0.01 cm². (If the teacher wants extra paper for the folds, the rule becomes "at least the surface, and at most X % more".)
- When the area is smaller: "The paper is too small", and when bigger: "The paper is too big"; the player can try again at once.
- When the paper is right: the formula with the player's numbers is shown, then the animation of the present being wrapped and put in its box.

**US-08 / US-09 (volume and surface of a box)**
- Step 1: the level shows the volume of the box in cm³; its sizes are not shown. The player enters the length, width and height, or the radius and height.
- Rectangular box: volume = length × width × height. Round box: volume = 3.14 × radius × radius × height.
- Step 1 is right when the sizes are those of the box, in any order. Another box with the same volume is not a wrong answer: the game says the volume is right and gives a clue.
- Step 2: the level shows the faces of the box with their sizes. The player enters the total surface area.
- Rectangular box: surface = 2 × (length × width + length × height + width × height).
- Round box: surface = 2 × 3.14 × radius × radius + 2 × 3.14 × radius × height.
- Both steps allow a rounding difference of 0.01, as for the paper.

**US-11 / US-13 (levels and progress)**
- Level 1 is open at the first start; each passed level opens the next one.
- Progress and stars stay after closing the app and restarting the phone.

**US-14 / US-15 (languages)**
- Every text on screen exists in Khmer and English; the switch takes effect at once, without restarting.

## 5. Levels and increments

| Increment | Levels | The game shows | The player enters | Formula |
|---|---|---|---|---|
| 1 | 1–4 | present and its surface | rectangular paper: length and width | length × width |
| 2 | 5–8 | present and its surface | round paper: radius | radius × radius × 3.14 |
| 3 | 9–12 | volume of a rectangular box | its length, width and height, then its surface | l × w × h, then 2 × (lw + lh + wh) |
| 3 | 13–15 | volume of a round box | its radius and height, then its surface | 3.14 × r × r × h, then 2 × 3.14 × r × r + 2 × 3.14 × r × h |

Each increment is a playable game that pupils can use; the next one adds new levels. The exact presents, sizes and answers are designed in the Design phase (owner: NGET DARAPICH) and checked by a second member.

## 6. Non-functional requirements

- **Platforms:** Android 8 and newer; iOS 13 and newer.
- **Offline:** the whole game works without internet; only the download needs it.
- **Performance:** a level opens in under 2 seconds on a mid-range Android phone.
- **Ease of use:** buttons at least 48 × 48 dp, a number keypad for inputs, readable Khmer font.
- **Privacy:** no account and no personal data are needed to play.
- **Size:** the `.apk` stays under 50 MB.

## 7. Out of scope

- Google Play Store and Apple App Store listing.
- Multiplayer and chat.
- Accounts and login (unless the team later builds the teacher statistics in US-20).

## 8. Open questions for the teacher

1. Must the paper be exactly the surface of the present, or a little bigger for the folds and the overlap? If bigger, how much?
2. Do we keep π = 3.14 for all round levels?
3. Which school grade is the game for (this decides the numbers and the hardest levels)?
4. iOS: which installation method (see `deployment-plan.md`)?
