# Level design: Geometry Game

Plan task T8 "Design the 15 levels with checked answers" · Owner: NGET DARAPICH · Updated 2026-12-08, to be reviewed at the "Design reviewed" milestone (2026-12-09). Second check: one more team member (suggested: ANG PANHA, who builds the check in the level engine).

## 1. What this document covers

The 15 levels of the game: the present, the sizes the player sees, the right answer, the hint, the wrong answers the game must catch, and how the present is folded. The levels follow [requirements.md](requirements.md): the player finds how big the **wrapping paper** (or card paper) must be from the **surface** of the present.

Files:

- `assets/levels/levels.json`: the 15 levels, read by the level engine. Field names are a proposal; they follow the level file format from the architecture task once it is agreed. To change a level, edit this file directly.
- `test/levels_test.dart`: checks every answer in `../../Downloads/levels.json`. It must pass after every change.

```
flutter test test/levels_test.dart
```

`pubspec.yaml` must list the assets so the game can load them:

```yaml
flutter:
  assets:
    - assets/levels/
    - assets/presents/
```

## 2. Rules used for every level

- Sizes in cm, π = 3.14 (as taught in school).
- The paper is right when its area is within **0.01 cm²** of the surface. Smaller: "The paper is too small"; bigger: "The paper is too big".
- Rectangular paper: area = length × width. Any pair with the right area passes; the tables give the suggested pair that the hint leads to.
- Round paper: area = radius × radius × 3.14. Only one radius passes.
- Every size the player types has at most 2 decimals.
- Inside each group the numbers grow, and decimals come after whole numbers.

## 3. Increment 1: levels 1–4, flat presents on rectangular paper

The game shows the present and its surface; the player enters the length and width of the paper.

| Level | Present (EN / KM) | Surface shown | Answer: paper | Check |
|---|---|---|---|---|
| 1 | Notebook / សៀវភៅកត់ត្រា | 15 cm² | 5 × 3 cm | 5 × 3 = 15 ✔ |
| 2 | Photo frame / ស៊ុមរូបថត | 24 cm² | 6 × 4 cm | 6 × 4 = 24 ✔ |
| 3 | Story book / សៀវភៅរឿង | 48 cm² | 8 × 6 cm | 8 × 6 = 48 ✔ |
| 4 | Box of chocolates / ប្រអប់សូកូឡា | 37.5 cm² | 7.5 × 5 cm | 7.5 × 5 = 37.5 ✔ |

Level 1 keeps the numbers of the example in the requirements (5 × 3 = 15), so the tutorial can use it. All four presents are flat, so they fold well in a rectangular sheet.

## 4. Increment 2: levels 5–8, round presents on round paper

The game shows the present and its surface; the player enters the radius of the paper.

| Level | Present (EN / KM) | Shape | Surface shown | Answer: radius | Check |
|---|---|---|---|---|---|
| 5 | Ball / បាល់ | ball | 12.56 cm² | 2 cm | 2 × 2 × 3.14 = 12.56 ✔ |
| 6 | Wall clock / នាឡិកាព្យួរជញ្ជាំង | flat | 28.26 cm² | 3 cm | 3 × 3 × 3.14 = 28.26 ✔ |
| 7 | Globe / គំរូភពផែនដី | ball | 19.625 cm² | 2.5 cm | 2.5 × 2.5 × 3.14 = 19.625 ✔ |
| 8 | Round mirror / កញ្ចក់មូល | flat | 63.585 cm² | 4.5 cm | 4.5 × 4.5 × 3.14 = 63.585 ✔ |

Two ball-shaped and two flat round presents, so each fold method (section 7) comes twice. Level 7 is the globe example from the requirements. A radius 0.1 cm too small or too big is always rejected (checked by the tool).

## 5. Increment 3: levels 9–12, rectangular boxes

The game shows the box with its length, width and height. Step 1: the player enters the surface. Step 2: the player enters a paper (length × width) with that area.

| Level | Present (EN / KM) | Box l × w × h | Answer: surface | Answer: paper | Working |
|---|---|---|---|---|---|
| 9 | Puzzle cube / គូបល្បែងប្រាជ្ញា | 3 × 3 × 3 cm | 54 cm² | 9 × 6 cm | 2 × (9 + 9 + 9) = 54 ✔ |
| 10 | Watch / នាឡិកាដៃ | 4 × 4 × 2 cm | 64 cm² | 8 × 8 cm | 2 × (16 + 8 + 8) = 64 ✔ |
| 11 | Teddy bear / តុក្កតាខ្លាឃ្មុំ | 5 × 4 × 3 cm | 94 cm² | 10 × 9.4 cm | 2 × (20 + 15 + 12) = 94 ✔ |
| 12 | Pair of shoes / ស្បែកជើងមួយគូ | 10 × 6 × 2.5 cm | 200 cm² | 20 × 10 cm | 2 × (60 + 25 + 15) = 200 ✔ |

Order: a cube (all faces the same), a square base, three different faces (the 5 × 3 × 4 = 94 example from the requirements), then a decimal height.

## 6. Increment 3: levels 13–15, round boxes (could have)

The game shows the radius and the height. Step 1: the surface. Step 2: a rectangular paper with that area.

| Level | Present (EN / KM) | Radius, height | Answer: surface | Answer: paper | Working |
|---|---|---|---|---|---|
| 13 | Candle / ទៀន | r 1, h 4 cm | 31.4 cm² | 10 × 3.14 cm | 6.28 + 25.12 = 31.4 ✔ |
| 14 | Tin of cookies / កំប៉ុងនំខូគី | r 2, h 3 cm | 62.8 cm² | 10 × 6.28 cm | 25.12 + 37.68 = 62.8 ✔ |
| 15 | Toy drum / ស្គរលេង | r 5, h 5 cm | 314 cm² | 31.4 × 10 cm | 157 + 157 = 314 ✔ |

Working = top and bottom circles (2 × 3.14 × r × r) + side (2 × 3.14 × r × h). The sizes make the surface 6.28 × a whole number, so the paper has an easy 10 cm side. If the plan drops levels 13–15, the game still has 12 complete levels.

## 7. How each present is folded

The game is for pupils and students who have real wrapping paper or card paper and want to wrap their present or make a box for it. The wrap animation (plan task of KEO CHANPONLORK) can follow these steps.

| Levels | Material | Steps |
|---|---|---|
| 1–4 (flat presents) | Wrapping paper, rectangle | 1. Lay the paper flat, present face down in the middle. 2. Fold the left side over. 3. Fold the right side over with a small overlap and tape it. 4. Fold each end into a triangle, tape it, add a ribbon. |
| 5, 7 (ball, globe) | Wrapping paper, circle | 1. Present in the middle of the round paper. 2. Lift the edge all around, making small pleats. 3. Gather the paper at the top. 4. Twist the top and tie a ribbon. |
| 6, 8 (wall clock, round mirror) | Wrapping paper, circle | 1. Present in the middle of the round paper. 2. Fold a small piece of the edge over the present. 3. Keep folding small pleats all the way round. 4. Tape the middle and cover it with a sticker or bow. |
| 9–12 (boxes) | Card paper, box net | 1. Draw the net: top and bottom l × w, front and back l × h, two sides w × h. 2. Cut it out and press a ruler along the fold lines. 3. Put the present on the bottom face and fold the four sides up. 4. Fold the lid over and tape or glue the edges. |
| 13–15 (round boxes) | Card paper, tube and two circles | 1. Cut a rectangle (2 × 3.14 × r) × h and two circles of radius r. 2. Roll the rectangle around the present and glue the seam. 3. Tape the bottom circle on. 4. Put the top circle on as the lid. |

For the box and round-box levels the card net has exactly the area of the surface, so the answer is the card the player really cuts. Example for level 11 (5 × 4 × 3): faces 20 + 20 + 15 + 15 + 12 + 12 = 94 cm².

## 8. Hints (after two wrong answers)

Every hint is in English and Khmer in `../../Downloads/levels.json`.

| Levels | Hint (English) | Example |
|---|---|---|
| 1–4 | Try a length of L cm. The width is surface ÷ L. | Level 1: "Try a length of 5 cm. The width is 15 ÷ 5." |
| 5–8 | radius × radius = surface ÷ 3.14. Which number times itself makes it? | Level 5: "radius × radius = 12.56 ÷ 3.14 = 4" |
| 9–12 | Add the three different faces, then multiply by 2. | Level 9: "9 + 9 + 9, then multiply by 2" |
| 13–15 | Top and bottom circles, plus the side. Add them. | Level 13: "6.28 cm² + 25.12 cm²" |

## 9. Wrong answers the game must catch

Each level in `../../Downloads/levels.json` has a `wrong` list with typical mistakes and the message the game must show; the unit tests for the paper check can use it directly.

| Mistake | Levels | Message |
|---|---|---|
| One side 1 cm too short / too long | 1–4 | too small / too big |
| Diameter typed instead of radius | 5–8 | too big |
| Radius 0.5 cm too small | 5–8 | too small |
| Forgot the × 2 (only three faces) | 9–12 | too small |
| Volume typed instead of surface | 9–12 | too small |
| Forgot the top and bottom circles, or used only one circle | 13–15 | too small |

## 10. How the answers were checked

`test/levels_test.dart` reads `../../Downloads/levels.json` and computes every surface again from what the player sees (the box sizes, the radius and height), with the same maths as the game. It checks:

- 15 levels with ids 1–15, a different present each time, the right kind of level for each increment;
- English and Khmer names and hints for every level;
- every surface answer and every answer paper passes the 0.01 cm² rule;
- paper sizes are positive with at most 2 decimals;
- a radius 0.1 cm off is rejected;
- every wrong answer in the `wrong` list gives the expected message;
- the first level of each group is the easiest.

The test runs with the other Flutter tests, so the automatic APK build on GitHub can run it on every push and stop the build if a level has a wrong answer.

## 11. Points for the design review

- **Exact paper or extra paper** (open question 1 for the teacher). The levels use "paper area = surface". Real wrapping paper (levels 1–8) needs a little more for the overlap, and a plain rectangle cannot be folded into a box net. Two choices:
  - keep "area = surface" as the maths lesson and show the fold steps as the reward animation, or
  - make the levels practical: allow extra paper in levels 1–8 (for example at least the surface and at most 20 % more), and in levels 9–15 ask for the card sheet that the net fits on (level 11: about 11 × 14 cm).
- **π = 3.14** for all round levels (open question 2): kept.
- **Requirements example**: the teddy bear moved from rectangular paper to the box in level 11 (a bear is put in a box, not in a flat sheet). The example table in `requirements.md` should be updated to match.
- **Old wording**: the earlier plan export and the project description on gicitc.com still speak of *volume* levels. These levels follow the wrapping-paper version in the repository; the gicitc.com plan and description should be updated.
- **Khmer text**: the Khmer names and hints should be read by a second Khmer speaker before the language task.
- **Pictures**: each level names an image `assets/presents/<id>.png`; 15 pictures are needed for the mock-ups and the game.

## Changes

| Date | Change | Why |
|---|---|---|
| 2026-12-08 | First version: 15 levels with checked answers | Plan task T8 |
| 2026-12-08 | Teddy bear moved from level 1 to level 11 (box); level 1 is now a notebook; the toy car was removed | A bear is put in a box, not in a flat sheet |
| 2026-12-08 | Level 8: birthday cake replaced by a round mirror (same size) | A cake is not wrapped in paper; a mirror is flat and folds with pleats |
| 2026-12-08 | Fold steps for each kind of present added | Players use real wrapping paper or card paper |
| 2026-12-08 | The level check is a Dart test (`test/levels_test.dart`) instead of Python scripts; `../../Downloads/levels.json` is edited directly | The project is Flutter, so the check runs with `flutter test` and needs no other language |
