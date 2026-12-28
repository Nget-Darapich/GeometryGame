# Geometry Game Test Plan

Code-Corp · IT Project Management (I5, 2026–2027 Semester 1) · 28 Dec 2026 · Test lead: KUOCH CHYHANG

## About this plan

This plan sets out how Code-Corp will test the Geometry Game from increment 1 (10 Dec 2026) to the release on 22 Jan 2027. It says what we test, how, on which phones, who does it, and when a feature counts as done.

| Item | Detail |
| --- | --- |
| Project | Geometry Game: a Flutter mobile game where pupils enter dimensions or radiuses so a box fits a birthday present |
| Team | Code-Corp: KEO CHANPONLORK (project manager), ANG PANHA, CHHEANG HOKLENG, KUOCH CHYHANG, NGET DARAPICH |
| Test lead | KUOCH CHYHANG |
| Code | [github.com/Nget-Darapich/GeometryGame](https://github.com/Nget-Darapich/GeometryGame) |

The test cases use the levels in `docs/LEVEL_DESIGN.md`. Status on 28 Dec: all 15 level files and the game screens are on `main` (24 Dec). On GitHub, 102 automatic tests pass and 1 placeholder is skipped. The first manual run (28 Dec, APK build 10, Android Studio emulator) found all 15 levels playing correctly, the Khmer text incomplete (L-01 fails), and saved progress to recheck (P-06). See "Test runs".

## Scope

We test everything a pupil sees and every rule that decides whether an answer is right. Anything outside the game app and its download page is out of scope.

**In scope**

- All 15 levels: rectangular paper (1–4), round paper (5–8), rectangular boxes (9–12) and round boxes (13–15), where the pupil finds the sizes from the volume, then the total surface. Every level shows the present in 3D; levels 1–8 measure flat (2D) paper
- Level engine: loading the level files (JSON) and checking the area, the volume and the surface
- Level screen: the present, the inputs and the "too small" and "too big" messages
- Wrapping animation, the box view and the box unfolding into its net
- Level map, stars and saved progress
- Khmer and English text and the language switch
- Hints and tutorial; sounds only if they are built (US-17, could have)
- The Android app (APK 1.0) and the download website on the VPS; the iPhone app (IPA) only if the team builds one (decision D9)

**Out of scope**

- Load and security testing of the download website
- Publishing on Google Play or the App Store, which is not in the project plan
- Android versions older than 8 and iOS versions older than 13 (requirements, section 6)

## How we test

We use six kinds of testing, from small automatic checks of the maths up to pupils playing the game.

| Type | What it checks | How | When |
| --- | --- | --- | --- |
| Unit tests | One function alone: the area and surface maths, the fit check, reading inputs, loading each level file | Automatic, `flutter test` | Increments 1–3, on every push |
| Widget tests | One screen: the level screen shows the right message for an answer | Automatic, `flutter test` | Increments 1–3 |
| Integration tests | Parts working together: play level 1, level 2 opens, progress is saved | Automatic, `integration_test` on an emulator | Increments 2–3, first written 28–31 Dec |
| Manual tests | The test cases in this plan, played by hand on the emulator, and on the real phones where needed | Checklist | Before each APK delivery: APK 0.1 (built 24 Dec, run 28 Dec), 8 Jan (midterm demo) and 18 Jan |
| Play test | Whether pupils understand and enjoy the game | 5 pupils, observed | 11–13 Jan 2027 on APK 0.2; a first round on APK 0.1, new date to agree with the PM |
| Acceptance tests | The release build meets the exit criteria | Full checklist on the release build | 19–21 Jan 2027 |

Automatic checks protect every level:

- Levels 1–8: for each level file, the designed answer from `docs/LEVEL_DESIGN.md` must pass, and the common mistakes (one side 1 cm off, a radius 0.1 cm off, the diameter) must fail (`test/level_answers_test.dart`, 57 tests).
- Levels 9–15: for each level file, the designed sizes and surface must pass; the common mistakes are checked on one level each (`test/box_level_session_test.dart`, 17 tests).
- Level map and stars: `test/app_state_test.dart` (4 tests).
- `flutter test` runs on GitHub for every pull request and every push to `main` (`.github/workflows/flutter-test.yml`). A failing test shows a red cross on the pull request.

## Test environment

Most testing runs on the Android emulator. Two real phones cover what the emulator cannot show: the speed of a real phone, Khmer fonts, installing the app and the play test.

| Device | Used for |
| --- | --- |
| Android emulator, small and large screens | Integration tests and most manual tests |
| Mid-range Android phone | G-01, G-07, G-09, L-02, R-01, R-03 and the play test |
| iPhone | R-02 (the iPhone install method) and L-02 |

- **Why real phones:** the requirements ask that a level opens in under 2 seconds on a mid-range Android phone, and the deployment plan asks to test the iPhone install on a real iPhone.
- **Flutter:** every member uses the same Flutter version, written in the README.
- **Test data:** the level files in `assets/levels/`, listed as Flutter assets in `pubspec.yaml`. All 15 level files are in the repository (24 Dec).
- **Language:** manual runs alternate, Khmer at one APK delivery and English at the next. The release check uses both.

## Test cases: area levels (1–8)

Every answer gives one of three results: right, "too small" or "too big". The rules come from the requirements (US-02, US-03, US-06): the paper is right when its area equals the present's surface, within 0.01 cm².

Only the area counts, so any length and width with the right area pass. The examples are level 1 (pencil case, 15 cm²) and level 7 (globe, 19.625 cm²) from the level design. These cases are automated in `test/level_session_test.dart` and `test/level_answers_test.dart`.

The circle area uses 3.14, as the requirements and the project plan say: radius × radius × 3.14. If the code used the exact value of π, it would show 78.54 instead of 78.5 and could reject a pupil's correct answer.

| ID | What we check | Input | Expected result |
| --- | --- | --- | --- |
| A-01 | Right rectangle, level 1 pencil case 15 cm² | 5 × 3 | Right: shows 5 × 3 = 15 cm², then the present is wrapped |
| A-02 | Paper too small | 4 × 3 | "Too small" (12 cm²) |
| A-03 | Paper too big | 6 × 3 | "Too big" (18 cm²) |
| A-04 | Length and width swapped | 3 × 5 | Right |
| A-05 | Another shape, same area | 7.5 × 2 | Right, because only the area counts |
| A-06 | Decimal written out | 5.0 × 3.0 | Right, the same as 5 × 3 |
| A-07 | Right circle, globe 19.625 cm² | r = 2.5 | Right: shows 2.5 × 2.5 × 3.14 = 19.625 cm² |
| A-08 | Circle too small | r = 2 | "Too small" (12.56 cm²) |
| A-09 | Circle too big | r = 3 | "Too big" (28.26 cm²) |
| A-10 | Diameter typed instead of radius | r = 5 | "Too big" (78.5 cm²) |
| A-11 | Rounding difference | Areas 0.01 cm² off, then 0.02 cm² off | 0.01 cm² off is right; 0.02 cm² off is "too small" or "too big" |
| A-12 | Very thin paper with the right area | 15 × 1 | Right under the current rule (D2); changes if the team decides otherwise (decision D12) |

## Test cases: box levels (9–15)

Levels 9–15 follow the requirements as changed on 24 Dec (US-08, US-09, decision D10). Each level has two steps and no paper step:

1. **Step 1:** the game shows the volume (cm³); the pupil types the sizes of the box: length, width and height, or radius and height for a round box.
2. **Step 2:** the game shows the faces; the pupil types the total surface (cm²).

Both steps are checked within 0.01, with 3.14 for π. The examples come from the level design (sections 5, 6 and 9):

- Level 9 is a puzzle cube: 27 cm³, 3 × 3 × 3 cm, surface 54 cm².
- Level 11 is a teddy bear: 60 cm³, 5 × 4 × 3 cm, surface 94 cm².
- Level 13 is a candle: 62.8 cm³, r = 2 cm, h = 5 cm, surface 87.92 cm².

On level 13 the curved side (62.8 cm²) has the same number as the volume (62.8 cm³), so S-14 also covers "volume typed instead of surface" on that level.

| ID | What we check | Input | Expected result |
| --- | --- | --- | --- |
| S-01 | Step 1, right sizes, level 9 | 3, 3, 3 | Right; step 2 opens |
| S-02 | Step 1, sizes in another order, level 11 | 3, 5, 4 | Right, because a box turned on its side is the same box |
| S-03 | Step 1, another box with the right volume | Level 9: 9, 3, 1 (27 cm³) | Not a wrong answer: a clue says the volume is right but these are not the sizes of this box; no star is lost |
| S-04 | Step 1, box too small | Level 9: 3, 3, 2 (18 cm³) | "Too small" |
| S-05 | Step 1, box too big | Level 9: 3, 3, 4 (36 cm³) | "Too big" |
| S-06 | Step 1, right round box, level 13 | r = 2, h = 5 | Right; step 2 opens |
| S-07 | Step 1, diameter typed instead of radius | Level 13: r = 4, h = 5 (251.2 cm³) | "Too big" |
| S-08 | Step 2, right surface, level 9 | 54 | Right; the level is cleared and the folding steps show |
| S-09 | Step 2, only one face | Level 9: 9 | "Too small" |
| S-10 | Step 2, the × 2 forgotten (only three faces) | Level 11: 47 (20 + 15 + 12) | "Too small" |
| S-11 | Step 2, volume typed instead of surface | Level 11: 60 | "Too small" |
| S-12 | Step 2, volume typed instead of surface, on the one level where the volume is bigger | Level 15 toy drum: 471 | "Too big" (surface 345.4 cm²) |
| S-13 | Step 2, right round surface, level 13 | 87.92 | Right; the level is cleared |
| S-14 | Step 2, only the curved side | Level 13: 62.8 | "Too small" |
| S-15 | Step 2, the circles forgotten or only one circle | Level 13: 25.12, then 75.36 | "Too small" both times |
| S-16 | Step 2, surface rounded (rule test) | Level 14 tin of cookies: 175.8 instead of 175.84 | "Too small": 0.04 cm² off is more than the 0.01 cm² allowed (decision D1) |
| S-17 | What each step shows | Open level 9, then pass step 1 | Step 1 shows the volume (27 cm³) and hides the sizes; step 2 shows the 6 faces with their sizes (US-08) |
| S-18 | Box unfolds into its net | Pass step 1 of level 9 | The box unfolds into its flat net (US-10, should have) |
| S-19 | Tries over both steps | Level 9: two wrong answers in step 1, one in step 2 | 3 tries count for the stars and the hint (decision D13) |

## Test cases: input checks (every level)

A wrong input must never crash the game or count as an answer. Run these on one level of each type: 1, 5, 9 and 13.

| ID | Input | Expected result |
| --- | --- | --- |
| I-01 | Empty box, then Check | A message asks for a number; no "too small" |
| I-02 | 0 | A message says the size must be more than 0 |
| I-03 | −5 | The minus sign is blocked, or the same message as I-02 |
| I-04 | Letters, such as abc | Number keyboard only, or a clear message |
| I-05 | Comma decimal, 5,5 | Read as 5.5 (requirements, US-02) |
| I-06 | Khmer digit ៥ | Read as 5 (requirements, US-14) |
| I-07 | Very large number, 99999999 | "Too big"; no crash, the box view does not freeze |
| I-08 | Many decimals, 5.123456 | Accepted and kept as typed |
| I-09 | Spaces around the number | Read as the number |
| I-10 | Check pressed many times quickly | One result only; stars counted once |

## Test cases: progress, language and game features

These cases cover everything around the levels: the map, saving, the two languages, the 3D presents, the wrapping animation, the box view, hints and sounds.

| ID | Feature | What we do | Expected result |
| --- | --- | --- | --- |
| P-01 | Level map | First launch after install | Only level 1 is open; levels 2–15 are locked |
| P-02 | Level map | Tap a locked level | It does not open |
| P-03 | Level map | Pass level 1 | Level 2 opens on the map |
| P-04 | Stars | Pass levels with different numbers of tries | 1 to 3 stars, more for fewer tries (US-12, decision D5) |
| P-05 | Stars | Replay a passed level and do worse | The best stars are kept |
| P-06 | Saved progress | Pass level 3, close the app, restart the phone, reopen | Level 4 is open and the stars are kept (US-13) |
| P-07 | Saved progress | Install a newer APK over the old one | Progress and stars are kept |
| P-08 | Saved progress | Leave mid-level (home button or a phone call), then come back | Same level, inputs still there |
| L-01 | Language | Switch to Khmer | Every screen is in Khmer, with no English left and no missing text |
| L-02 | Language | Read Khmer text on the mid-range Android phone and the iPhone | Letters and subscripts show correctly, nothing cut off or overlapping |
| L-03 | Language | Switch language in the middle of a level, then close and reopen the app | The text changes at once without restarting, and the choice is kept (US-15) |
| L-04 | Language | Check messages, hints and tutorial | "Too small", "too big", hints and tutorial appear in both languages |
| L-05 | Language | Check units | cm and cm² show correctly in both languages |
| L-06 | Language | Turn on Khmer numerals | Numbers and formulas show in Khmer numerals, such as ៥ × ៣ = ១៥ (US-14) |
| G-01 | Box view | Open a box level on the mid-range Android phone | The box and its net draw smoothly, with no freezing (US-10) |
| G-02 | Wrapping animation | Give a right answer | The present is wrapped and put in its box (US-05) |
| G-03 | Tutorial | Open level 1 for the first time | A short tutorial appears and can be skipped (US-16) |
| G-04 | Hints | Give two wrong answers on each level type | A hint appears and matches the level (US-07) |
| G-05 | Sounds | Turn sound off, close and reopen | Sound stays off (US-17, only if sounds are built) |
| G-06 | Screen | Rotate the phone during a level | Layout stays usable, or stays upright; answers are kept |
| G-07 | Speed | Open levels 1, 5, 9 and 13 on the mid-range Android phone | Each level opens in under 2 seconds (requirements, section 6) |
| G-08 | Ease of use | Check every button and input on the smallest emulator screen | Buttons are at least 48 × 48 dp; inputs open a number keypad (requirements, section 6) |
| G-09 | 3D present | Open levels 1, 5, 9 and 13 on the mid-range Android phone | The 3D present appears whole and moves smoothly, with no freezing (decision D11) |

## Test cases: install and release

The release counts only when a pupil can download, install and play the game without help from the team.

| ID | What we check | Expected result |
| --- | --- | --- |
| R-01 | The APK from the automatic GitHub build, on the mid-range Android phone | Installs and opens on the level map |
| R-02 | The IPA on the test iPhone | Installs and opens, if the team builds an IPA (decision D9) |
| R-03 | The download page on the VPS, opened in a phone browser | The page loads; the APK link downloads, and the IPA link if there is one |
| R-04 | The downloaded file is the latest version | The version number in the app matches the release |
| R-05 | Play in airplane mode | All 15 levels can be played without internet (requirements, section 6) |
| R-06 | Uninstall, then reinstall | The app starts fresh at level 1 |
| R-07 | The size of the APK file | Under 50 MB (requirements, section 6) |
| R-08 | First launch after install | No account or personal data is asked for (requirements, section 6) |

## Play test with 5 pupils

The play test, from 11 to 13 Jan 2027, uses APK 0.2 (levels 1–8) and checks whether real pupils understand the game without help. It passes when at least 4 of the 5 pupils finish level 1 without help and no one meets a crash.

A first, shorter round runs on APK 0.1 on a date to agree with the PM (planned 24–25 Dec): a few pupils play levels 1–4 and the team notes where they get stuck. What they find goes into increment 2.

**Before the test**

- Agree the pupils' grade with the team (decision D8) and ask a teacher to help find 5 pupils.
- Get permission from each pupil's parent or teacher. Write no names: call them Pupil A to E.
- Take no photos or videos of faces without permission.
- Install the latest build on the mid-range Android phone, reset the progress, and prepare a test save that opens levels 4, 5 and 8.

**During the test (about 20 minutes per pupil)**

1. Hand over the phone with no explanation and let the pupil start with the tutorial.
2. Ask them to play level 1, then levels 4, 5 and 8.
3. Help only when the pupil has been stuck for 2 minutes, and note each time you help.
4. At the end, ask two questions on a 1–5 smiley scale: Was it fun? Was it easy to understand?

**What we record**

| Pupil | Language | Level 1 done without help? | Tries on levels 1, 4, 5, 8 | Times helped | Where stuck | Fun (1–5) | Easy (1–5) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | | | | | | | |
| B | | | | | | | |
| C | | | | | | | |
| D | | | | | | | |
| E | | | | | | | |

Every problem seen by two or more pupils becomes a GitHub issue before APK 0.3 is built on 18 Jan.

## Entry and exit criteria

Testing of a feature starts once it is merged and the APK builds. An increment, and the release, is done only when every exit item below is ticked.

**Entry: before testing a feature**

- The feature is merged into the main branch and the automatic APK build passes.
- The level files for that feature's levels are in the repository.

**Exit: each APK delivery (APK 0.1 on 23 Dec, built 24 Dec; APK 0.2 on 8 Jan; APK 0.3 on 18 Jan)**

- [ ] All unit and widget tests pass on GitHub
- [ ] Every manual test case for the increment's features passes on the emulator, and on the real phones where needed
- [ ] No critical or high bugs are open for the increment's features

**Exit: release (22 Jan 2027)**

- [ ] Every test case in this plan passes on the release build
- [ ] No critical or high bugs are open, and open medium bugs are listed in the release notes
- [ ] The play test is done, and every problem seen by two or more pupils is fixed
- [ ] APK 1.0 installs from the download website, and the IPA if there is one
- [ ] All text is present in Khmer and English

## Schedule and responsibilities

Testing runs in every increment: automatic tests while features are built, a manual run at each APK delivery, pupils trying APK 0.1 and APK 0.2, and acceptance tests before the release on 22 Jan 2027.

| Dates | Testing activity | Who |
| --- | --- | --- |
| 3–7 Dec 2026 | Write the test plan | KUOCH CHYHANG |
| 9 Dec | Design review: decisions D1–D10 | Whole team |
| 11–23 Dec | Unit tests for the paper check: done 23 Dec (pull requests #3 and #4) | ANG PANHA, KUOCH CHYHANG |
| 24–28 Dec | APK 0.1 built on 24 Dec, one day late; first manual run on 28 Dec, all 15 levels | KUOCH CHYHANG |
| To agree with the PM | Pupils try APK 0.1 (planned 24–25 Dec) | KUOCH CHYHANG |
| 28–31 Dec | Integration tests | KUOCH CHYHANG |
| 8 Jan 2027 | Midterm demo, APK 0.2 delivered: manual run, levels 1–8 | Whole team |
| 11–13 Jan | Play test with 5 pupils on APK 0.2 | KUOCH CHYHANG |
| 14–15 Jan | Box-level unit tests: review `box_level_session_test.dart` (24 Dec) and add the common mistakes for every box level (proposed, not yet in the project plan) | KUOCH CHYHANG |
| 18 Jan | APK 0.3 delivered: manual run, levels 9–15 | Whole team |
| 19–21 Jan | Acceptance tests and bug fixes | ANG PANHA, KUOCH CHYHANG |
| 19–21 Jan | Download site and install tests | CHHEANG HOKLENG |
| 22 Jan | Release | Whole team |

Each APK delivery includes a full manual run of that increment's test cases on the emulator and the mid-range Android phone. Three holidays (29 Dec, 1 Jan, 7 Jan) fall in increment 2. The box-level tests (14–15 Jan) are a proposal, not yet in the project plan.

| Person | Testing role |
| --- | --- |
| KUOCH CHYHANG | Test lead: writes and updates this plan, writes the unit, widget and integration tests, runs the manual checklist before each APK delivery, collects pupils' feedback on APK 0.1, runs the play test, runs the acceptance tests with ANG PANHA, checks bug fixes |
| ANG PANHA | Runs the acceptance tests with KUOCH CHYHANG and leads bug fixes (19–21 Jan); fixes bugs in the level engine, surface check and level map |
| KEO CHANPONLORK | Project manager: approves this plan at the design review; fixes bugs in the level screen, wrapping animation and box view |
| NGET DARAPICH | Delivers the 15 level files with checked answers; fixes level data bugs |
| CHHEANG HOKLENG | Runs `flutter test` and the APK and IPA builds on GitHub; tests the download website and installs; fixes language, hint and tutorial bugs |

## Test runs

Every manual run is recorded here. Each failure becomes a GitHub issue (see "Reporting bugs").

| Date | Build | Device | What was run | Result | Issues |
| --- | --- | --- | --- | --- | --- |
| 28 Dec | APK build 10 (24 Dec) | Android Studio emulator | Levels 1–15, saved progress (P-06), Khmer (L-01) | All 15 levels play correctly. L-01 fails: some screens are still in English. P-06 to recheck with the app fully closed, because the code keeps progress in memory only (`lib/state/app_state.dart`) | L-01: medium, CHHEANG HOKLENG |

## Reporting bugs

Every bug goes into GitHub Issues on the project repository, with the label `bug` and one severity label. It is assigned to the owner of that feature in the project plan, and the tester who found it checks the fix before closing it.

Each issue includes:

1. A one-line title saying what goes wrong, such as "Level 6 says too big for the right radius"
2. The steps to make it happen again
3. The expected result and the actual result
4. The phone model, Android or iOS version, app version and language
5. A screenshot or screen recording

| Severity | Meaning | Example | Fix by |
| --- | --- | --- | --- |
| Critical | Crash, lost progress, or a level that cannot be passed | The app closes when Check is pressed | The next APK delivery |
| High | A wrong answer accepted, or a right answer rejected | r = 5 says "too big" | The next APK delivery |
| Medium | Wrong text, a missing translation, or a layout problem | Khmer text cut off on a small screen | The release |
| Low | Looks slightly off, no effect on play | A star icon not centred | When there is time |

## Risks

The biggest testing risk now is that big changes reach `main` without review, as on 24 Dec, so the game and the test cases drift apart.

| Risk | Effect on testing | What we do |
| --- | --- | --- |
| Changes pushed straight to `main` without a pull request (301 files on 24 Dec) | Nobody reviews them before they reach the game, and the test cases fall behind | Ask the repository owner (NGET DARAPICH) to turn on branch protection: pull requests only, with the tests passing |
| The rules change again, as the box rule did on 24 Dec | Test cases check the old rule | Recheck the cases whenever `docs/LEVEL_DESIGN.md` or `docs/REQUIREMENTS.md` changes |
| Saved progress (US-13) is not built: the code keeps progress in memory only | P-06 to P-08 fail once the app is fully closed | Recheck P-06 with a full close; if it fails, open a critical issue for ANG PANHA (T26, due 6 Jan) |
| A level file has a wrong answer (maths error) | Pupils cannot pass, or pass with a wrong answer | A second member checks each answer by hand; the automatic check runs every level's answer |
| An IPA downloaded from a website usually cannot be installed on an ordinary iPhone without Apple signing (a developer account, TestFlight or registered devices) | R-02 may fail, and iPhone pupils may not get the game | Decide before increment 3 whether there is an iPhone app (decision D9) and test it on the test iPhone; test Android first |
| The wrapping animation takes too long and is replaced by pre-drawn images, the project plan's fallback | G-01 and G-02 no longer match the game | The app shows step pictures for now; rewrite G-02 if they stay |
| 3D presents, wrapping animation or box view slow on cheap phones | The game feels broken | Run G-01, G-02 and G-09 on the mid-range Android phone as soon as they work |
| Only two real phones | Problems on other phone brands are missed | Test most cases on the emulator; borrow a second Android phone for the release check |
| Khmer text shows badly on some phones | Pupils cannot read the game | Run L-02 on the real phones early in increment 2 |
| Three holidays (29 Dec, 1 Jan, 7 Jan) fall in increment 2 | Less time for unit and integration tests | Write tests while each feature is built, not at the end of the increment |
| Pupils or permission not ready | The first round on APK 0.1 and the play test (11–13 Jan) are late | Contact a teacher now (decision D8) |
| The VPS is down on the presentation day | R-03 fails during the demo | Check the download page the day before; the APK is also on GitHub and a phone has the game installed |

## Decisions

These questions set the expected results in the test cases. The requirements already answer D1, D2, D3, D6 and D7, so the team only confirms those. D4 and D10 were settled on 24 Dec. D12 and D13 are new (28 Dec).

- [ ] D1. How close counts as right? Requirements: within 0.01 cm². Still open with the teacher: may the paper be a little bigger for the folds? A pupil who rounds 175.84 to 175.8 on level 14 gets "too small" (S-16).
- [ ] D2. Does only the area count? Requirements: yes, the paper is right when its area equals the surface (A-05).
- [ ] D3. Is paper with length and width swapped right? Yes, because the area is the same (A-04).
- [x] D4. Box levels: what shape is the paper for a round box? Settled 24 Dec: box levels have no paper step, so the question no longer applies.
- [ ] D5. Stars: the requirements give 1 to 3 stars, more for fewer tries (US-12). How many tries earn 3, 2 and 1 star?
- [ ] D6. Comma decimals and Khmer numerals? Requirements: both are accepted (I-05, I-06).
- [ ] D7. Does the game need the internet? Requirements: no, the whole game works offline (R-05).
- [ ] D8. Which grade are the pupils in, and which teacher or school helps? Pupils are needed from 24 Dec, for the feedback on APK 0.1.
- [ ] D9. Is there an iPhone app? The project plan only publishes APK 1.0, but GitHub now also builds an IPA (`.github/workflows/flutter-ipa.yml`). Decide how pupils install it (US-19, should have).
- [x] D10. Volume or surface for levels 9–15? Settled 24 Dec (decision on the project scope, `docs/LEVEL_DESIGN.md`): the pupil finds the sizes from the volume, then the total surface (S-01 to S-19). The plan on gicitc.com is older (sprints, release on 8 Feb) and should still be updated to match.
- [ ] D11. Presents are shown in 3D in every level; levels 1–8 measure flat (2D) paper, and levels 9–15 a 3D box. Neither the requirements nor the plan says this yet: write it in requirements.md, section 5 (G-09).
- [ ] D12. Can a very thin paper count as right? Under D2, 15 × 1 on level 1 or 24 × 1 on level 2 is right, but such a strip cannot cover the present, which US-02 asks for ("so that it covers the present"). Decide with the teacher together with question 1 of the requirements (extra paper for the folds). Test case A-12.
- [ ] D13. Do the tries of step 1 and step 2 of a box level count together for the stars? The code counts them together; the Figma does not say (`docs/LEVEL_DESIGN.md`, section 11). Test case S-19.
