# Level design: Geometry Game

Plan task T8 "Design the 15 levels with checked answers" · Owner: NGET DARAPICH · Updated 2026-12-24 to match the Figma mock-up. Second check: one more team member (suggested: ANG PANHA, who builds the check in the level engine).

## 1. What this document covers

**Source of truth:** the Figma file [GeometryGame](https://www.figma.com/design/m6MIzjmsttJz8lpu7Dn8Dp/GeometryGame). When this document and the Figma play screens differ, the Figma is right and this document must be corrected.

The 15 levels of the game: the present, the sizes the player sees, the right answer, the hint, the wrong answers the game must catch, and how the present is folded. The levels follow [requirements.md](requirements.md): in levels 1–8 the player finds how big the **wrapping paper** must be from the **surface** of the present. In levels 9–15 the player finds the sizes of a **gift box** from its **volume**, then its **total surface area**.

Files:

- `assets/levels/level_XX.json`: one file per level, read by the level engine. All 15 files exist.
- `test/level_answers_test.dart`: checks the answers of the paper levels (1–8).
- `test/box_level_session_test.dart`: checks the volumes and surfaces of the box levels (9–15).

```
flutter test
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
- Stars: 3 on the first try, 2 on the second, 1 from the third try on (45 stars in total).
- Rectangular paper: area = length × width. Any pair with the right area passes; the tables give the suggested pair that the hint leads to.
- Round paper: area = radius × radius × 3.14. Only one radius passes.
- Box levels have two steps. Step 1: the volume is within 0.01 cm³ of the target **and** the sizes are those of the box, in any order. Another box with the right volume (9 × 3 × 1 is also 27 cm³) costs no star: the game says the volume is right and gives a clue, first the height of the box, then also its width. Step 2: the total surface area is within 0.01 cm² of the surface of the box.
- Rectangular box: volume = length × width × height; surface = 2 × (l × w + l × h + w × h).
- Round box: volume = 3.14 × r × r × h; surface = 2 × 3.14 × r × r + 2 × 3.14 × r × h.
- Every size the player types has at most 2 decimals.
- Inside each group the numbers grow, and decimals come after whole numbers.

## 3. Increment 1: levels 1–4, flat presents on rectangular paper

The game shows the present and its surface; the player enters the length and width of the paper.

| Level | Present (EN / KM) | Surface shown | Answer: paper | Check |
|---|---|---|---|---|
| 1 | Pencil case / ប្រអប់ដាក់ខ្មៅដៃ | 15 cm² | 5 × 3 cm | 5 × 3 = 15 ✔ |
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
| 8 | Mini CD / ស៊ីឌីតូច | flat | 63.585 cm² | 4.5 cm | 4.5 × 4.5 × 3.14 = 63.585 ✔ |

Two ball-shaped and two flat round presents. Each has its own fold method (section 7). Level 7 is the globe example from the requirements. A radius 0.1 cm too small or too big is always rejected (checked by the tool).

## 5. Increment 3: levels 9–12, rectangular boxes

- **Step 1 of 2.** The game shows the present and a **target volume**. The player enters the length, width and height of the box. Button: "Check fit".
- **Step 2 of 2.** The game shows the 6 faces of the box with their sizes. The player enters the **total surface area**. Button: "Check surface".

The player does not enter a paper size in these levels.

| Level | Present (EN / KM) | Step 1 shows: volume | Step 1 answer: l × w × h | Step 2 shows: faces | Step 2 answer: surface | Working (surface) |
|---|---|---|---|---|---|---|
| 9 | Puzzle cube / គូបល្បែងប្រាជ្ញា | 27 cm³ | 3 × 3 × 3 cm | 6 × (3 × 3) | 54 cm² | 6 × 9 = 54 ✔ |
| 10 | Watch / នាឡិកាដៃ | 32 cm³ | 4 × 4 × 2 cm | 2 × (4 × 4), 4 × (4 × 2) | 64 cm² | 32 + 32 = 64 ✔ |
| 11 | Teddy bear / តុក្កតាខ្លាឃ្មុំ | 60 cm³ | 5 × 4 × 3 cm | 2 × (5 × 4), 2 × (5 × 3), 2 × (4 × 3) | 94 cm² | 40 + 30 + 24 = 94 ✔ |
| 12 | Pair of shoes / ស្បែកជើងមួយគូ | 150 cm³ | 10 × 6 × 2.5 cm | 2 × (10 × 6), 2 × (10 × 2.5), 2 × (6 × 2.5) | 200 cm² | 120 + 50 + 30 = 200 ✔ |

Order: a cube (all faces the same), a square base, three different faces, then a decimal height.

## 6. Increment 3: levels 13–15, round boxes (could have)

- **Step 1 of 2.** The game shows the present and a **target volume**. The player enters the radius and the height.
- **Step 2 of 2.** The game shows the 2 circle ends and the curved side as a rectangle (2 × 3.14 × r wide, h high). The player enters the **total surface area**.

| Level | Present (EN / KM) | Step 1 shows: volume | Step 1 answer: radius, height | Step 2 shows: curved side | Step 2 answer: surface | Working (surface) |
|---|---|---|---|---|---|---|
| 13 | Candle / ទៀន | 62.8 cm³ | r 2, h 5 cm | 12.56 × 5 cm | 87.92 cm² | 25.12 + 62.8 = 87.92 ✔ |
| 14 | Tin of cookies / កំប៉ុងនំខូគី | 150.72 cm³ | r 4, h 3 cm | 25.12 × 3 cm | 175.84 cm² | 100.48 + 75.36 = 175.84 ✔ |
| 15 | Toy drum / ស្គរលេង | 471 cm³ | r 5, h 6 cm | 31.4 × 6 cm | 345.4 cm² | 157 + 188.4 = 345.4 ✔ |

Working = the two circles (2 × 3.14 × r × r) + the curved side (2 × 3.14 × r × h). If the plan drops levels 13–15, the game still has 12 complete levels.

## 7. How each present is folded

After the right answer the game shows these steps one by one, then "Gift wrapped!". The wrap animation (plan task of KEO CHANPONLORK) follows them. Wording shortened from the Figma fold screens.

**Levels 1–4 (flat presents, 6 steps, the same for each)**

1. Place the present face down in the middle of the paper.
2. Bring one side of the paper over the present and tape it.
3. Pull the other side over so it overlaps, and tape the seam.
4. At one end, tuck the sides in to make two triangle corners.
5. Fold the bottom flap up over the corners and tape it. Repeat at the other end.
6. Tie a ribbon and finish with a bow.

**Level 5, ball (5 steps)**

1. Place the ball in the centre of the paper.
2. Roll the paper around the ball into a tube.
3. Tape the seam.
4. Twist both ends tightly.
5. Tie a ribbon bow on each twisted end.

**Level 6, wall clock (6 steps)**

1. Prepare the paper with two dashed circles: the clock face and the rim depth.
2. Cut 16 slits around the edge, stopping at the rim depth line.
3. Place the clock face down in the centre.
4. Fold tab 1 flat over the back.
5. Fold the other tabs in order, overlapping like a fan.
6. Tuck the last tab under tab 1 and close the centre with a round sticker.

**Level 7, globe (8 steps)**

1. Cut a square sheet (side = 2.5 × the height of the globe) and turn it like a diamond (corners A, B, C, D).
2. Place the globe diagonally, its top towards corner A.
3. Fold corner C up over the stand.
4. Roll corner D towards B into a cone, keeping A sharp.
5. Tape the long seam and the tip at A.
6. Leave 3 cm below the stand and trim the rest.
7. Snip 6–8 tabs around the bottom, fold them in and tape them flat.
8. Pinch pyramid edges, then add a ribbon bow and a gift tag.

**Level 8, mini CD (8 steps)**

1. Cut a square sheet and turn it like a diamond (corners A, B, C, D).
2. Place the CD in the centre (in a thin sleeve if it is bare).
3. Fold bottom corner C up past the centre.
4. Fold left corner D across the centre, over C.
5. Fold right corner B across the centre and tape the seam.
6. Fold top corner A down into a triangle flap, like an envelope.
7. Close the tip of A with a round sticker.
8. Tie a thin ribbon and add a gift tag.

**Levels 9 and 10, rectangular boxes (8 steps)**

1. Draw the cross net. Level 9: six 3 × 3 cm squares. Level 10: lid and base 4 × 4 cm, four walls 4 × 2 cm.
2. Add glue tabs on the side edges and a tuck flap on the lid.
3. Cut along the outer outline only, not the fold lines.
4. Score the dashed fold lines with a ruler.
5. Pre-fold the walls, tabs and lid.
6. Glue the tabs and press the 4 walls together.
7. Put the present inside and fold the lid over.
8. Tuck in the lid flap and tie a ribbon.

**Level 13, candle (round box, 8 steps)**

1. Cut 4 card parts: the wall (12.56 × 5 cm plus tab strips), the bottom disc (4 cm across), the lid disc (3 mm wider) and the lid rim.
2. Score the 1.5 cm strip and snip tabs every 2 cm on the wall and the lid rim.
3. Roll the wall into a tube and glue the 2 cm seam tab.
4. Fold the tabs in, add glue and press the bottom disc on.
5. Build the lid the same way: roll the rim, fold its tabs in, glue the lid disc on top.
6. Cover the tabs with paper discs inside the bottom and the lid.
7. Put the candle inside and slide the lid on.
8. Tie a ribbon and bow around the box.

**Levels 11, 12, 14 and 15** have no fold screens of their own, because they are folded like earlier levels: 11 and 12 use the steps of level 10, 14 and 15 use the steps of level 13, each with its own sizes.

## 8. Hints (after two wrong answers)

The Figma says when a hint appears (after 2 wrong tries) but not its text, so the texts below are the team's proposal. Every hint is needed in English and Khmer.

| Levels | Hint (English) | Example |
|---|---|---|
| 1–4 | Try a length of L cm. The width is surface ÷ L. | Level 1: "Try a length of 5 cm. The width is 15 ÷ 5." |
| 5–8 | radius × radius = surface ÷ 3.14. Which number times itself makes it? | Level 5: "radius × radius = 12.56 ÷ 3.14 = 4" |
| 9–12, step 1 | length × width × height = volume. Try a length and a width; the height is volume ÷ (length × width). | Level 9: "Try 3 × 3. The height is 27 ÷ 9." |
| 9–12, step 2 | Add the three different faces, then multiply by 2. | Level 9: "9 + 9 + 9, then multiply by 2" |
| 13–15, step 1 | radius × radius × height = volume ÷ 3.14. | Level 13: "62.8 ÷ 3.14 = 20 = 2 × 2 × 5" |
| 13–15, step 2 | Two circle ends, plus the curved side. Add them. | Level 13: "25.12 cm² + 62.8 cm²" |

## 9. Wrong answers the game must catch

In the Figma, a wrong answer in the paper levels shows "The paper is too small" with both areas ("Your area: 12 cm² < Target: 15 cm²"). A box level shows the comparison in the title, for example "Too big (66 cm² > 54 cm²)".

| Mistake | Levels | Message |
|---|---|---|
| One side 1 cm too short / too long | 1–4 | too small / too big |
| Diameter typed instead of radius | 5–8; 13–15 step 1 | too big |
| Radius 0.5 cm too small | 5–8 | too small |
| Forgot to multiply by 3.14 | 13–15 step 1 | too small |
| Forgot the × 2 (only three faces) | 9–12 step 2 | too small |
| Volume typed instead of surface | 9–14 step 2 | too small |
| Volume typed instead of surface | 15 step 2 (471 > 345.4) | too big |
| Forgot the circles, or used only one circle | 13–15 step 2 | too small |

## 10. How the answers were checked

Every volume and surface of levels 9–15 was worked out again from the box sizes on 2026-12-24 and matches the Figma. The numbers of levels 1–8 did not change. A second team member still has to check the new levels.

The tests cover the same answers: `test/level_answers_test.dart` for levels 1–8 (a level without a file is skipped) and `test/box_level_session_test.dart` for levels 9–15.

## 11. Points for the design review

**To agree before coding**

- **Do the tries of step 1 and step 2 count together for the stars?** The Figma does not say. The code counts them together.
- **Exact paper or extra paper** (open question 1 for the teacher). Levels 1–8 use "paper area = surface"; real wrapping paper needs a little more for the overlap.

**To correct in the Figma** (all 140 exported screens checked on 2026-12-24)

The app already has these corrections; the Figma still has to follow. The fold pictures in the app (`assets/folds/`) are cut from the exported screens at normal size: export them again at 3× for sharp pictures, with the same file names.

Wrong content:

- **LevelSelect**, levels 13–15: still the old sizes (r 1 h 4, r 2 h 3, r 5 h 5). Levels 9–15 also show the sizes, which are the answers of step 1. Show the volumes instead: 27, 32, 60, 150, 62.8, 150.72 and 471 cm³.
- **Play09, 11, 12, 14 and 15 _Step2_Success**: still the old paper sizes (9 × 6, 9.4 × 10, 20 × 10, 16 × 10.99, 20 × 17.27). Show the sum of the faces, as levels 10 and 13 do.
- **Play09 and Play13 _TooSmall / _TooBig**: say "Step 1 of 2 · Check area" but compare the surface of step 2.
- **HowToPlay**, parts 3 and 4: still ask for a sheet of wrapping paper and do not explain the volume step.
- **All play screens**: the grey examples in the input boxes are the right answers.
- **Levels 5, 7 and 8**: the player finds a round paper, but the fold screens use a rectangular or square sheet.

Missing screens:

- A wrong answer in step 1 (volume), and the hint itself.

Display mistakes:

- cm² and cm³ show an empty box instead of ² or ³ on Home, LevelSelect and the label at the top of the play screens. Settings shows empty boxes for the Khmer digits.
- PauseMenu shows "Not Found!" instead of the game behind it.
- The grid of the play screens is only one bar at the top and one on the left.
- LevelSelect: the teddy bear has a car icon.
- LevelComplete is an old version ("Step 1 of 4"); L01_Fold_1 replaces it.

**Still open**

- **π = 3.14** for all round levels (open question 2): kept.
- **Khmer text**: the names and hints should be read by a second Khmer speaker, first the new names of levels 1 and 8. The Figma has no Khmer screens to compare with.
- **Pictures**: each level needs a picture of its present, 15 in total.

## Changes

| Date | Change | Why |
|---|---|---|
| 2026-12-08 | First version: 15 levels with checked answers | Plan task T8 |
| 2026-12-08 | Teddy bear moved from level 1 to level 11 (box); level 1 is now a notebook; the toy car was removed | A bear is put in a box, not in a flat sheet |
| 2026-12-08 | Level 8: birthday cake replaced by a round mirror (same size) | A cake is not wrapped in paper; a mirror is flat and folds with pleats |
| 2026-12-08 | Fold steps for each kind of present added | Players use real wrapping paper or card paper |
| 2026-12-08 | The level check is a Dart test (`test/levels_test.dart`) instead of Python scripts; `../../Downloads/levels.json` is edited directly | The project is Flutter, so the check runs with `flutter test` and needs no other language |
| 2026-12-24 | Level 1: notebook replaced by a pencil case; level 8: round mirror replaced by a mini CD (same sizes) | Match the Figma |
| 2026-12-24 | Levels 9–15: step 1 finds the sizes from the volume, step 2 finds the total surface area; the paper size is no longer asked | Match the Figma |
| 2026-12-24 | New sizes for levels 13 (r 2, h 5), 14 (r 4, h 3) and 15 (r 5, h 6) | Match the Figma |
| 2026-12-24 | Fold steps, hints, wrong answers, file list and review points updated | Match the Figma and the files in the repository |
| 2026-12-24 | Step 1 of levels 9–15 only accepts the sizes of the box; another box with the right volume gets a clue and costs no star | Step 2 always shows the faces of that box |
| 2026-12-24 | Volume accepted as step 1 of levels 9–15; levels 11, 12, 14 and 15 reuse the fold steps of levels 10 and 13 | Decision on the project scope |
| 2026-12-24 | Level 8: fold steps 5–8 taken from the new Figma screens | The Figma guide is complete |
