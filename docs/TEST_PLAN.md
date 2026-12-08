# Geometry Game Test Plan

Code-Corp · IT Project Management (I5, 2026–2027 Semester 1) · Version 0.1, 8 Dec 2026 · Test lead: KUOCH CHYHANG

## About this plan

This plan sets out how Code-Corp will test the Geometry Game from Sprint 1 (10 Dec 2026) to the release on 8 Feb 2027. It says what we test, how, on which phones, who does it, and when a feature counts as done.

| Item | Detail |
| --- | --- |
| Project | Geometry Game: a Flutter mobile game where pupils enter dimensions or radiuses so a box fits a birthday present |
| Team | Code-Corp: KEO CHANPONLORK (project manager), ANG PANHA, CHHEANG HOKLENG, KUOCH CHYHANG, NGET DARAPICH |
| Test lead | KUOCH CHYHANG |
| Version | 0.1, draft for the design review on 9 Dec 2026 |
| Based on | The project plan (PLAN.md in the repository and gicitc.com) and the requirements and user stories in the repository |
| Code | [github.com/Nget-Darapich/GeometryGame](https://github.com/Nget-Darapich/GeometryGame) |

The area test cases use the examples from the requirements. The volume test cases use example sizes, which will be replaced with the real values once the level design (15 presents with sizes and checked answers) is finished.

## Scope

We test everything a pupil sees and every rule that decides whether an answer is right. Anything outside the game app and its download page is out of scope.

**In scope**

- All 15 levels: rectangle bottoms (1–4), circle bottoms (5–8), box volume (9–12), cylinder volume (13–15)
- Level engine: loading the level files (JSON) and checking the area and the volume
- Level screen: the present, the inputs and the "too small" and "too big" messages
- 3D box and cylinder view, the box growing with the height, the present dropping in
- Level map, stars and saved progress
- Khmer and English text and the language switch
- Hints, tutorial and sounds
- The Android app (APK), the iPhone app (IPA) and the download website on the VPS

**Out of scope**

- Load and security testing of the download website
- Publishing on Google Play or the App Store, which is not in the project plan
- Android versions older than 8 and iOS versions older than 13 (requirements, section 6)

## How we test

We use six kinds of testing, from small automatic checks of the maths up to pupils playing the game.

| Type | What it checks | How | When |
| --- | --- | --- | --- |
| Unit tests | One function alone: the area and volume maths, the fit check, reading inputs, loading each level file | Automatic, `flutter test` | Sprints 1–3, on every push |
| Widget tests | One screen: the level screen shows the right message for an answer | Automatic, `flutter test` | Sprints 1–3 |
| Integration tests | Parts working together: play level 1, level 2 opens, progress is saved | Automatic, `integration_test` on an emulator | Sprints 2–3 |
| Manual tests | The test cases in this plan, played by hand on the emulator, and on the real phones where needed | Checklist | Before each sprint review and the midterm demo |
| Play test | Whether pupils understand and enjoy the game | 5 pupils, observed | 19–25 Jan 2027 |
| Acceptance tests | The release build meets the exit criteria | Full checklist on the release build | 26 Jan – 8 Feb 2027 |

Two automatic checks protect every level:

- For each of the 15 level files, the level's checked answer must pass, and the same answer made 1 cm smaller or 1 cm bigger must fail.
- `flutter test` runs on GitHub in the same workflow as the automatic APK build, so a push that breaks a test fails the build.

## Test environment

Most testing runs on the Android emulator. Two real phones cover what the emulator cannot show: the speed of a real phone, Khmer fonts, installing the app and the play test.

| Device | Used for |
| --- | --- |
| Android emulator, small and large screens | Integration tests and most manual tests |
| Mid-range Android phone | G-01, G-07, L-02, R-01, R-03 and the play test |
| iPhone | R-02 (the iPhone install method) and L-02 |

- **Why real phones:** the requirements ask that a level opens in under 2 seconds on a mid-range Android phone, and the deployment plan asks to test the iPhone install on a real iPhone.
- **Flutter:** every member uses the same Flutter version, written in the README.
- **Test data:** the 15 level files in the repository. Until they are final, the test cases use example sizes.
- **Language:** manual runs alternate, Khmer at one sprint review and English at the next. The release check uses both.

## Test cases: area levels (1–8)

Every answer gives one of three results: right, "too small" or "too big". The rules come from the requirements (US-02, US-03, US-06): the paper is right when its area equals the present's surface, within 0.01 cm².

Only the area counts, so any length and width with the right area pass. The examples are the teddy bear (15 cm²) and the globe (19.625 cm²) from the requirements. These cases are automated in `test/area_check_test.dart`.

The circle area uses 3.14, as the requirements and the project plan say: radius × radius × 3.14. If the code used the exact value of π, it would show 78.54 instead of 78.5 and could reject a pupil's correct answer.

| ID | What we check | Input | Expected result |
| --- | --- | --- | --- |
| A-01 | Right rectangle, teddy bear 15 cm² | 5 × 3 | Right: shows 5 × 3 = 15 cm², then the present is wrapped |
| A-02 | Paper too small | 4 × 3 | "Too small" (12 cm²) |
| A-03 | Paper too big | 6 × 3 | "Too big" (18 cm²) |
| A-04 | Paper turned round | 3 × 5 | Right |
| A-05 | Another shape, same area | 7.5 × 2 | Right, because only the area counts |
| A-06 | Decimal written out | 5.0 × 3.0 | Right, the same as 5 × 3 |
| A-07 | Right circle, globe 19.625 cm² | r = 2.5 | Right: shows 2.5 × 2.5 × 3.14 = 19.625 cm² |
| A-08 | Circle too small | r = 2 | "Too small" (12.56 cm²) |
| A-09 | Circle too big | r = 3 | "Too big" (28.26 cm²) |
| A-10 | Diameter typed instead of radius | r = 5 | "Too big" (78.5 cm²) |
| A-11 | Rounding difference | Areas 0.01 cm² off, then 0.02 cm² off | 0.01 cm² off is right; 0.02 cm² off is "too small" or "too big" |

## Test cases: volume levels (9–15)

A volume answer is correct only when the volume is right and the present fits on each side. The examples use a box-shaped present of 10 × 6 × 4 cm (240 cm³) and a tube-shaped present of radius 3 cm and height 10 cm (282.6 cm³).

**Open question:** the requirements (section 5) make levels 9–15 about the surface of a box or cylinder, but the project plan calls them volume levels. These cases follow the project plan; if the team keeps the surface, they are rewritten (decision D10).

| ID | What we check | Input | Expected result |
| --- | --- | --- | --- |
| V-01 | Correct box | 10 × 6 × 4 | Correct (240 cm³), the present drops into the 3D box |
| V-02 | Box too low | 10 × 6 × 3 | "Too small" (180 cm³) |
| V-03 | Box too high | 10 × 6 × 5 | "Too big" (300 cm³) |
| V-04 | Right volume, present does not fit | 20 × 6 × 2 | Not correct: 2 cm is lower than the present; message follows decision D4 |
| V-05 | 3D box grows with the height | Type height 1, 2, 3, 4 | The box gets taller at each step and matches the number |
| V-06 | Correct cylinder | r = 3, h = 10 | Correct (282.6 cm³), the present drops in |
| V-07 | Cylinder too short | r = 3, h = 8 | "Too small" (226.08 cm³) |
| V-08 | Cylinder too tall | r = 3, h = 12 | "Too big" (339.12 cm³) |
| V-09 | Right volume, radius too small | r = 2, h = 22.5 | Not correct: the present is wider than the cylinder; message follows decision D4 |
| V-10 | 3D cylinder grows with the height | Type height 2, 5, 10 | The cylinder gets taller at each step |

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
| I-07 | Very large number, 99999999 | "Too big"; no crash, the 3D view does not freeze |
| I-08 | Many decimals, 5.123456 | Accepted and kept as typed |
| I-09 | Spaces around the number | Read as the number |
| I-10 | Check pressed many times quickly | One result only; stars counted once |

## Test cases: progress, language and game features

These cases cover everything around the levels: the map, saving, the two languages, the 3D view, hints and sounds.

| ID | Feature | What we do | Expected result |
| --- | --- | --- | --- |
| P-01 | Level map | First launch after install | Only level 1 is open; levels 2–15 are locked |
| P-02 | Level map | Tap a locked level | It does not open |
| P-03 | Level map | Pass level 1 | Level 2 opens on the map |
| P-04 | Stars | Pass levels with different numbers of tries | Stars follow the star rule (decision D5) |
| P-05 | Stars | Replay a passed level and do worse | The best stars are kept |
| P-06 | Saved progress | Pass level 3, close the app fully, reopen | Level 4 is open and the stars are kept |
| P-07 | Saved progress | Install a newer APK over the old one | Progress and stars are kept |
| P-08 | Saved progress | Leave mid-level (home button or a phone call), then come back | Same level, inputs still there |
| L-01 | Language | Switch to Khmer | Every screen is in Khmer, with no English left and no missing text |
| L-02 | Language | Read Khmer text on the mid-range Android phone and the iPhone | Letters and subscripts show correctly, nothing cut off or overlapping |
| L-03 | Language | Switch language, close and reopen the app | The chosen language is kept |
| L-04 | Language | Check messages, hints and tutorial | "Too small", "too big", hints and tutorial appear in both languages |
| L-05 | Language | Check units | cm, cm² and cm³ show correctly in both languages |
| G-01 | 3D view | Open a volume level on the mid-range Android phone | The box draws and grows smoothly, with no freezing |
| G-02 | 3D view | Give a correct answer | The present drops into the box or cylinder |
| G-03 | Tutorial | First launch | The tutorial appears once and can be skipped |
| G-04 | Hints | Give two wrong answers on each level type | A hint appears and matches the level (US-07) |
| G-05 | Sounds | Turn sound off, close and reopen | Sound stays off |
| G-06 | Screen | Rotate the phone during a level | Layout stays usable, or stays upright; answers are kept |
| G-07 | Speed | Open levels 1, 5, 9 and 13 on the mid-range Android phone | Each level opens in under 2 seconds (requirements, section 6) |

## Test cases: install and release

The release counts only when a pupil can download, install and play the game without help from the team.

| ID | What we check | Expected result |
| --- | --- | --- |
| R-01 | The APK from the automatic GitHub build, on the mid-range Android phone | Installs and opens on the level map |
| R-02 | The IPA on the test iPhone | Installs and opens (see the iPhone risk below) |
| R-03 | The download page on the VPS, opened in a phone browser | The page loads; the APK and IPA links both download |
| R-04 | The downloaded file is the latest version | The version number in the app matches the release |
| R-05 | Play in airplane mode | All 15 levels can be played without internet (requirements, section 6) |
| R-06 | Uninstall, then reinstall | The app starts fresh at level 1 |

## Play test with 5 pupils

The play test, from 19 to 25 Jan 2027, checks whether real pupils understand the game without help. It passes when at least 4 of the 5 pupils finish level 1 without help and no one meets a crash.

**Before the test**

- Agree the pupils' grade with the team (decision D8) and ask a teacher to help find 5 pupils.
- Get permission from each pupil's parent or teacher. Write no names: call them Pupil A to E.
- Take no photos or videos of faces without permission.
- Install the latest build on the mid-range Android phone, reset the progress, and prepare a test save that opens levels 5, 9 and 13. The volume levels are built until 25 Jan, so check on 19 Jan whether 9 and 13 are ready.

**During the test (about 20 minutes per pupil)**

1. Hand over the phone with no explanation and let the pupil start with the tutorial.
2. Ask them to play level 1, then level 5, then levels 9 and 13 if they are ready.
3. Help only when the pupil has been stuck for 2 minutes, and note each time you help.
4. At the end, ask two questions on a 1–5 smiley scale: Was it fun? Was it easy to understand?

**What we record**

| Pupil | Language | Level 1 done without help? | Tries on levels 1, 5, 9, 13 | Times helped | Where stuck | Fun (1–5) | Easy (1–5) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | | | | | | | |
| B | | | | | | | |
| C | | | | | | | |
| D | | | | | | | |
| E | | | | | | | |

Every problem seen by two or more pupils becomes a GitHub issue before the Sprint 3 review on 25 Jan.

## Entry and exit criteria

Testing of a feature starts once it is merged and the APK builds. A sprint, and the release, is done only when every exit item below is ticked.

**Entry: before testing a feature**

- The feature is merged into the main branch and the automatic APK build passes.
- The level files for that feature's levels are in the repository.

**Exit: each sprint review (23 Dec, 11 Jan, 25 Jan)**

- [ ] All unit and widget tests pass on GitHub
- [ ] Every manual test case for the sprint's features passes on the emulator, and on the real phones where needed
- [ ] No critical or high bugs are open for the sprint's features

**Exit: release (8 Feb 2027)**

- [ ] Every test case in this plan passes on the release build
- [ ] No critical or high bugs are open, and open medium bugs are listed in the release notes
- [ ] The play test is done, and every problem seen by two or more pupils is fixed
- [ ] The APK and IPA install from the download website
- [ ] All text is present in Khmer and English

## Schedule and responsibilities

Testing runs in every sprint: automatic tests while features are built, a manual run at each review, the play test in Sprint 3 and acceptance tests before the release on 8 Feb 2027.

| Dates | Testing activity | Who |
| --- | --- | --- |
| 3–7 Dec 2026 | Write the test plan | KUOCH CHYHANG |
| 9 Dec | Design review: decisions D1–D10 | Whole team |
| 11–23 Dec | Unit tests: area check | KUOCH CHYHANG |
| 23 Dec | Sprint 1 review | Whole team |
| 24 Dec – 11 Jan 2027 | Unit and integration tests | KUOCH CHYHANG |
| 11 Jan | Midterm demo | Whole team |
| 12–25 Jan | Tests for volume levels | KUOCH CHYHANG |
| 19–25 Jan | Play test with 5 pupils | KUOCH CHYHANG |
| 25 Jan | Sprint 3 review | Whole team |
| 26 Jan – 8 Feb | Acceptance tests, bug fixes | ANG PANHA |
| 26 Jan – 1 Feb | Download site, install tests | CHHEANG HOKLENG |
| 8 Feb | Release | Whole team |

Each sprint review and the midterm demo include a full manual run of that sprint's test cases on the emulator and the mid-range Android phone. Three holidays (29 Dec, 1 Jan, 7 Jan) fall in Sprint 2.

| Person | Testing role |
| --- | --- |
| KUOCH CHYHANG | Test lead: writes and updates this plan, writes the unit, widget and integration tests, runs the manual checklist before each review, runs the play test, checks bug fixes |
| ANG PANHA | Runs the acceptance tests and leads bug fixes (26 Jan – 8 Feb); fixes bugs in the level engine, volume check and level map |
| KEO CHANPONLORK | Project manager: approves this plan at the design review; fixes bugs in the level screen, 3D view and height input |
| NGET DARAPICH | Delivers the 15 level files with checked answers; fixes level data bugs |
| CHHEANG HOKLENG | Adds `flutter test` to the GitHub build; tests the download website and installs; fixes language, hint and sound bugs |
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
| Critical | Crash, lost progress, or a level that cannot be passed | The app closes when Check is pressed | The next sprint review |
| High | A wrong answer accepted, or a right answer rejected | r = 5 says "too big" | The next sprint review |
| Medium | Wrong text, a missing translation, or a layout problem | Khmer text cut off on a small screen | The release |
| Low | Looks slightly off, no effect on play | A star icon not centred | When there is time |

## Risks

The biggest testing risk is that the fit rules and level sizes are not final yet, so the test cases must be updated after the design review.

| Risk | Effect on testing | What we do |
| --- | --- | --- |
| Level sizes and fit rules not final | Test cases use example values | Settle decisions D4, D5 and D10 on 9 Dec; update the cases when the level files are done |
| A level file has a wrong answer (maths error) | Pupils cannot pass, or pass with a wrong answer | A second member checks each answer by hand; the automatic check runs every level's answer |
| An IPA downloaded from a website usually cannot be installed on an ordinary iPhone without Apple signing (a developer account, TestFlight or registered devices) | R-02 may fail, and iPhone pupils may not get the game | Choose the install method before Sprint 3 (decision D9) and test it on the test iPhone; test Android first |
| The 3D view is replaced by pre-drawn 3D images with a simple animation, the project plan's fallback | G-01, G-02, V-05 and V-10 no longer match the game | Rewrite those cases to check the images and the animation |
| 3D view slow on cheap phones | The game feels broken | Run G-01 on the mid-range Android phone as soon as the 3D view works |
| Volume levels are late and fewer of them ship | Some volume cases have no level | Run V-01 to V-10 on the volume levels that ship |
| Only two real phones | Problems on other phone brands are missed | Test most cases on the emulator; borrow a second Android phone for the release check |
| Khmer text shows badly on some phones | Pupils cannot read the game | Run L-02 on the real phones early in Sprint 2 |
| Three holidays (29 Dec, 1 Jan, 7 Jan) fall in Sprint 2 | Less time for unit and integration tests | Write tests while each feature is built, not at the end of the sprint |
| Pupils or permission not ready by 19 Jan | The play test is late | Contact a teacher in early January |
| The VPS is down on the demo day | R-03 fails during the demo | Check the download page the day before; the APK is also on GitHub and a phone has the game installed |

## Decisions for the design review (9 Dec)

These questions set the expected results in the test cases. The requirements already answer D1, D2, D3, D6 and D7, so the team only confirms those at the design review and answers the rest.

- [ ] D1. How close counts as right? Requirements: within 0.01 cm². Still open with the teacher: may the paper be a little bigger for the folds?
- [ ] D2. Does only the area count? Requirements: yes, the paper is right when its area equals the surface (A-05).
- [ ] D3. Is paper turned round right? Yes, because the area is the same (A-04).
- [ ] D4. Which message appears when the volume is right but the present does not fit (V-04, V-09)?
- [ ] D5. Stars: the requirements give 1 to 3 stars, more for fewer tries (US-12). How many tries earn 3, 2 and 1 star?
- [ ] D6. Comma decimals and Khmer numerals? Requirements: both are accepted (I-05, I-06).
- [ ] D7. Does the game need the internet? Requirements: no, the whole game works offline (R-05).
- [ ] D8. Which grade are the play-test pupils in, and which teacher or school helps?
- [ ] D9. How will pupils install the iPhone app?
- [ ] D10. Levels 9–15: volume of the box (project plan) or surface of the box (requirements)? The volume check and its test cases depend on it.
