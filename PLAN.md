# Project plan: Geometry Game

Code-Corp · Final Year Project Team · IT Project Management (I5, 2026-2027 Semester 1)

Keep this file at the root of the repository (or in `docs/`) and update it every week: the weekly progress check compares it with the code. Tick a task when it is done (`- [x]`), and change the dates, the owners and the tasks when the plan changes; write why under "Changes to the plan".

## Goal

A Flutter game for Android and iOS, in Khmer and English. Each level shows a present (a teddy bear, a globe, …) and its surface; the player finds how big the wrapping paper must be (length and width, or a radius), and the wrapped present goes into its box. Harder levels show a box with its height, and the player first finds its surface. See `docs/REQUIREMENTS.md`.

## Life cycle

**Incremental.** A predictive start (requirements and design, approved at the gates M1 and M2), then three increments that each deliver a playable APK that pupils use, then testing, release and closing. Each increment adds new levels to the game already delivered; feedback comes from pupils playing each increment.

## How the schedule is built (Chapter 05)

- Each task is an **activity** (a verb phrase, one or two owners, a testable result); a **milestone** has zero duration and marks a gate.
- Durations are in **working days** (Monday to Friday, without the holidays of 2026-12-29, 2027-01-01 and 2027-01-07). A student works about **4 hours a day** on the project because of classes, so a 5-day task is about 20 hours of work.
- Every link is **finish-to-start (FS)**: a task starts when its predecessors are finished. Tasks with the same predecessor run **in parallel**. Each link is marked **mandatory** (the work needs the result) or **discretionary** (a team choice, for example one person cannot do two tasks at once); discretionary links are the first ones to remove if the plan must be compressed.
- The dates come from the links and the durations (forward and backward pass), not typed by hand. The **critical path** has zero float: a delay on it moves the release.
- One **visible reserve** (task T50, owned by the PM) protects the code freeze on gicitc.com (2027-01-25, 23:59).

## Team

| Member | Role |
|---|---|
| KEO CHANPONLORK | Project manager, frontend developer |
| ANG PANHA | Software developer |
| CHHEANG HOKLENG | DevOps engineer |
| KUOCH CHYHANG | Backend developer |
| NGET DARAPICH | Full-stack developer |

## Milestones

| Ref | Milestone | Date | Gate |
|---|---|---|---|
| T4 | Proposal approved | 2026-12-02 | G1: the teacher approves the requirements |
| T11 | Design reviewed | 2026-12-09 | G1: the teacher reviews the design |
| T20 | Increment 1 delivered (APK 0.1) | 2026-12-23 | Increment 1 used by pupils |
| T30 | Midterm demo, increment 2 delivered (APK 0.2) | 2027-01-08 | G2: midterm demo |
| T39 | Increment 3 delivered (APK 0.3) | 2027-01-18 | Increment 3 used by pupils |
| T45 | Release | 2027-01-22 | G3: release before the code freeze |
| T51 | Final presentation (day to be confirmed) | 2027-01-25 | G4: presentation in the week of 2027-01-25 (day to be confirmed) |

Everything (code, release, report and slides) is finished by 2027-01-22. The code and demo on gicitc.com can be changed until 2027-01-25, 23:59; the pre-exam week is 2027-01-25 to 2027-01-30.

## 1. Start (T1, 2026-11-26 to 2026-12-02)

- [x] Hold the kick-off: roles, repository, task board · 2026-11-26 to 2026-11-27 · KEO CHANPONLORK, ANG PANHA, CHHEANG HOKLENG, KUOCH CHYHANG, NGET DARAPICH
- [ ] Write the requirements and user stories · 2026-11-30 to 2026-12-02 · KEO CHANPONLORK
- [ ] **Milestone: Proposal approved** · 2026-12-02

## 2. Design (T5, 2026-12-03 to 2026-12-09)

- [ ] Design the architecture and the level file format (JSON) · 2026-12-03 to 2026-12-09 · ANG PANHA
- [x] Draw the screen mock-ups · 2026-12-03 to 2026-12-09 · CHHEANG HOKLENG · exports in `docs/UI_MOCKUPS.md` and `docs/mockups/`
- [ ] Design the 15 levels with checked answers · 2026-12-03 to 2026-12-09 · NGET DARAPICH
- [ ] Prototype the wrapping animation in Flutter · 2026-12-03 to 2026-12-09 · KEO CHANPONLORK
- [ ] Write the test plan · 2026-12-03 to 2026-12-07 · KUOCH CHYHANG
- [ ] **Milestone: Design reviewed** · 2026-12-09

## 3. Increment 1: rectangular paper (T12, 2026-12-10 to 2026-12-23)

- [ ] Plan increment 1 and order the backlog · 2026-12-10 · NGET DARAPICH
- [ ] Build the level engine and the paper-area check · 2026-12-11 to 2026-12-21 · ANG PANHA
- [ ] Build the level screen with the paper inputs and messages · 2026-12-11 to 2026-12-21 · KEO CHANPONLORK
- [ ] Create levels 1-4 (rectangular paper) · 2026-12-11 to 2026-12-15 · NGET DARAPICH
- [x] Set up the automatic APK build on GitHub · 2026-12-11 to 2026-12-16 · CHHEANG HOKLENG
- [ ] Write the unit tests for the paper check · 2026-12-11 to 2026-12-16 · KUOCH CHYHANG
- [ ] Integrate and build APK 0.1 · 2026-12-22 to 2026-12-23 · ANG PANHA, CHHEANG HOKLENG
- [ ] **Milestone: Increment 1 delivered (APK 0.1)** · 2026-12-23

## 4. Increment 2: round paper and wrapping (T21, 2026-12-24 to 2027-01-08)

- [ ] Collect pupils' feedback on APK 0.1 · 2026-12-24 to 2026-12-25 · KUOCH CHYHANG
- [ ] Build the round-paper check (radius) · 2026-12-24 to 2026-12-28 · ANG PANHA
- [ ] Create levels 5-8 (round paper) · 2026-12-24 to 2026-12-28 · NGET DARAPICH
- [ ] Build the wrapping animation · 2026-12-24 to 2027-01-04 · KEO CHANPONLORK
- [ ] Build the level map, stars and saved progress · 2026-12-30 to 2027-01-06 · ANG PANHA
- [ ] Add Khmer and English text with a language switch · 2026-12-24 to 2026-12-31 · CHHEANG HOKLENG
- [ ] Write the integration tests · 2026-12-28 to 2026-12-31 · KUOCH CHYHANG
- [ ] Integrate and build APK 0.2 · 2027-01-08 · ANG PANHA, CHHEANG HOKLENG
- [ ] **Milestone: Midterm demo, increment 2 delivered (APK 0.2)** · 2027-01-08

## 5. Increment 3: surface of boxes with the height (T31, 2027-01-11 to 2027-01-18)

- [ ] Build the box and cylinder surface check · 2027-01-11 to 2027-01-14 · ANG PANHA
- [ ] Build the box view with its unfolded paper (net) · 2027-01-11 to 2027-01-15 · KEO CHANPONLORK
- [ ] Create levels 9-12 (rectangular box) · 2027-01-11 to 2027-01-12 · NGET DARAPICH
- [ ] Create levels 13-15 (round box), only if time allows · 2027-01-13 to 2027-01-14 · NGET DARAPICH
- [ ] Add hints and the tutorial · 2027-01-11 to 2027-01-14 · CHHEANG HOKLENG
- [ ] Play-test APK 0.2 with 5 pupils · 2027-01-11 to 2027-01-13 · KUOCH CHYHANG
- [ ] Integrate and build APK 0.3 · 2027-01-18 · ANG PANHA, CHHEANG HOKLENG
- [ ] **Milestone: Increment 3 delivered (APK 0.3)** · 2027-01-18

## 6. Testing and release (T40, 2027-01-19 to 2027-01-22)

- [ ] Run the acceptance tests and fix the bugs · 2027-01-19 to 2027-01-21 · ANG PANHA, KUOCH CHYHANG
- [ ] Set up the download website on the VPS (Nginx) · 2027-01-19 to 2027-01-21 · CHHEANG HOKLENG
- [ ] Write the user guide in Khmer and English · 2027-01-21 to 2027-01-22 · NGET DARAPICH
- [ ] Publish APK 1.0 and update the code and demo links on gicitc.com · 2027-01-22 · KEO CHANPONLORK
- [ ] **Milestone: Release** · 2027-01-22

## 7. Closing (T46, 2027-01-15 to 2027-01-25)

- [ ] Write the final report · 2027-01-15 to 2027-01-20 · NGET DARAPICH
- [ ] Record the demo video · 2027-01-22 · CHHEANG HOKLENG
- [ ] Prepare the slides and rehearse · 2027-01-19 to 2027-01-21 · KEO CHANPONLORK
- [ ] Schedule reserve (owned by the PM), last day before the code freeze · 2027-01-25 · KEO CHANPONLORK
- [ ] **Milestone: Final presentation (day to be confirmed)** · 2027-01-25

## Dependencies

Every link is finish-to-start with no lag. T numbers are the references on gicitc.com.

| Task | Follows | Kind | Why |
|---|---|---|---|
| T3 Write the requirements and user stories | T2 Hold the kick-off: roles, repository, task board | mandatory | requirements are agreed with the whole team after roles are set |
| T4 Proposal approved | T3 Write the requirements and user stories | mandatory | the teacher approves the written requirements |
| T6 Design the architecture and the level file format (JSON) | T4 Proposal approved | mandatory | design starts from the approved scope |
| T7 Draw the screen mock-ups | T4 Proposal approved | mandatory | screens follow the approved user stories |
| T8 Design the 15 levels with checked answers | T4 Proposal approved | mandatory | levels follow the approved level list |
| T9 Prototype the wrapping animation in Flutter | T4 Proposal approved | mandatory | the prototype tests the riskiest approved feature |
| T10 Write the test plan | T4 Proposal approved | mandatory | tests follow the approved acceptance criteria |
| T11 Design reviewed | T6 Design the architecture and the level file format (JSON) | mandatory | all design work is reviewed together |
| T11 Design reviewed | T7 Draw the screen mock-ups | mandatory | — |
| T11 Design reviewed | T8 Design the 15 levels with checked answers | mandatory | — |
| T11 Design reviewed | T9 Prototype the wrapping animation in Flutter | mandatory | — |
| T11 Design reviewed | T10 Write the test plan | mandatory | — |
| T13 Plan increment 1 and order the backlog | T11 Design reviewed | mandatory | coding starts after the design review |
| T14 Build the level engine and the paper-area check | T13 Plan increment 1 and order the backlog | mandatory | work follows the increment plan |
| T15 Build the level screen with the paper inputs and messages | T13 Plan increment 1 and order the backlog | discretionary | built in parallel with C2 against the level file format agreed in B1 |
| T16 Create levels 1-4 (rectangular paper) | T13 Plan increment 1 and order the backlog | mandatory | levels use the format from B1 and the plan from C1 |
| T17 Set up the automatic APK build on GitHub | T13 Plan increment 1 and order the backlog | discretionary | independent of the game code, so in parallel |
| T18 Write the unit tests for the paper check | T13 Plan increment 1 and order the backlog | discretionary | tests written first from the formulas in the requirements |
| T19 Integrate and build APK 0.1 | T14 Build the level engine and the paper-area check | mandatory | needs every part of the increment |
| T19 Integrate and build APK 0.1 | T15 Build the level screen with the paper inputs and messages | mandatory | — |
| T19 Integrate and build APK 0.1 | T16 Create levels 1-4 (rectangular paper) | mandatory | — |
| T19 Integrate and build APK 0.1 | T17 Set up the automatic APK build on GitHub | mandatory | — |
| T19 Integrate and build APK 0.1 | T18 Write the unit tests for the paper check | mandatory | — |
| T20 Increment 1 delivered (APK 0.1) | T19 Integrate and build APK 0.1 | mandatory | — |
| T22 Collect pupils' feedback on APK 0.1 | T20 Increment 1 delivered (APK 0.1) | mandatory | pupils need the delivered APK |
| T23 Build the round-paper check (radius) | T20 Increment 1 delivered (APK 0.1) | mandatory | extends the engine delivered in increment 1 |
| T24 Create levels 5-8 (round paper) | T20 Increment 1 delivered (APK 0.1) | mandatory | — |
| T25 Build the wrapping animation | T20 Increment 1 delivered (APK 0.1) | mandatory | added to the level screen of increment 1 |
| T26 Build the level map, stars and saved progress | T23 Build the round-paper check (radius) | discretionary | same owner as D2 (resource levelling) |
| T27 Add Khmer and English text with a language switch | T20 Increment 1 delivered (APK 0.1) | mandatory | — |
| T28 Write the integration tests | T22 Collect pupils' feedback on APK 0.1 | discretionary | same owner as D1 (resource levelling) |
| T29 Integrate and build APK 0.2 | T24 Create levels 5-8 (round paper) | mandatory | needs every part of the increment |
| T29 Integrate and build APK 0.2 | T25 Build the wrapping animation | mandatory | — |
| T29 Integrate and build APK 0.2 | T26 Build the level map, stars and saved progress | mandatory | — |
| T29 Integrate and build APK 0.2 | T27 Add Khmer and English text with a language switch | mandatory | — |
| T29 Integrate and build APK 0.2 | T28 Write the integration tests | mandatory | — |
| T30 Midterm demo, increment 2 delivered (APK 0.2) | T29 Integrate and build APK 0.2 | mandatory | — |
| T32 Build the box and cylinder surface check | T30 Midterm demo, increment 2 delivered (APK 0.2) | mandatory | extends the engine of increment 2 |
| T33 Build the box view with its unfolded paper (net) | T30 Midterm demo, increment 2 delivered (APK 0.2) | mandatory | — |
| T34 Create levels 9-12 (rectangular box) | T30 Midterm demo, increment 2 delivered (APK 0.2) | mandatory | — |
| T35 Create levels 13-15 (round box), only if time allows | T34 Create levels 9-12 (rectangular box) | discretionary | same owner as E3; dropped first if late |
| T36 Add hints and the tutorial | T30 Midterm demo, increment 2 delivered (APK 0.2) | mandatory | — |
| T37 Play-test APK 0.2 with 5 pupils | T30 Midterm demo, increment 2 delivered (APK 0.2) | mandatory | pupils play the midterm version |
| T38 Integrate and build APK 0.3 | T32 Build the box and cylinder surface check | mandatory | needs every part of the increment |
| T38 Integrate and build APK 0.3 | T33 Build the box view with its unfolded paper (net) | mandatory | — |
| T38 Integrate and build APK 0.3 | T35 Create levels 13-15 (round box), only if time allows | mandatory | — |
| T38 Integrate and build APK 0.3 | T36 Add hints and the tutorial | mandatory | — |
| T38 Integrate and build APK 0.3 | T37 Play-test APK 0.2 with 5 pupils | mandatory | — |
| T39 Increment 3 delivered (APK 0.3) | T38 Integrate and build APK 0.3 | mandatory | — |
| T41 Run the acceptance tests and fix the bugs | T39 Increment 3 delivered (APK 0.3) | mandatory | tests run on the complete game |
| T42 Set up the download website on the VPS (Nginx) | T39 Increment 3 delivered (APK 0.3) | discretionary | could start earlier; kept after M5 so Hokleng finishes increment 3 first |
| T43 Write the user guide in Khmer and English | T39 Increment 3 delivered (APK 0.3) | mandatory | describes the finished game |
| T43 Write the user guide in Khmer and English | T47 Write the final report | discretionary | same owner as G1 (resource levelling) |
| T44 Publish APK 1.0 and update the code and demo links on gicitc.com | T41 Run the acceptance tests and fix the bugs | mandatory | only the tested game is published |
| T44 Publish APK 1.0 and update the code and demo links on gicitc.com | T42 Set up the download website on the VPS (Nginx) | mandatory | the APK goes on the download site |
| T44 Publish APK 1.0 and update the code and demo links on gicitc.com | T49 Prepare the slides and rehearse | discretionary | same owner as G3 (resource levelling) |
| T45 Release | T44 Publish APK 1.0 and update the code and demo links on gicitc.com | mandatory | — |
| T45 Release | T43 Write the user guide in Khmer and English | mandatory | the user guide is published with the APK |
| T47 Write the final report | T35 Create levels 13-15 (round box), only if time allows | discretionary | written from the delivered increments; Darapich is free after E4 |
| T48 Record the demo video | T41 Run the acceptance tests and fix the bugs | mandatory | shows the tested release candidate |
| T48 Record the demo video | T42 Set up the download website on the VPS (Nginx) | discretionary | same owner as F2 (resource levelling) |
| T49 Prepare the slides and rehearse | T39 Increment 3 delivered (APK 0.3) | discretionary | content is known after increment 3; Keo publishes F4 after |
| T50 Schedule reserve (owned by the PM), last day before the code freeze | T45 Release | mandatory | absorbs delays before the code freeze of 2027-01-25 |
| T51 Final presentation (day to be confirmed) | T47 Write the final report | mandatory | — |
| T51 Final presentation (day to be confirmed) | T48 Record the demo video | mandatory | — |
| T51 Final presentation (day to be confirmed) | T49 Prepare the slides and rehearse | mandatory | — |
| T51 Final presentation (day to be confirmed) | T50 Schedule reserve (owned by the PM), last day before the code freeze | mandatory | — |

## Critical path and float

| Ref | Task | Days | Start | Finish | Total float |
|---|---|---|---|---|---|
| T2 | Hold the kick-off: roles, repository, task board | 2 | 2026-11-26 | 2026-11-27 | 0 (critical) |
| T3 | Write the requirements and user stories | 3 | 2026-11-30 | 2026-12-02 | 0 (critical) |
| T6 | Design the architecture and the level file format (JSON) | 5 | 2026-12-03 | 2026-12-09 | 0 (critical) |
| T7 | Draw the screen mock-ups | 5 | 2026-12-03 | 2026-12-09 | 0 (critical) |
| T8 | Design the 15 levels with checked answers | 5 | 2026-12-03 | 2026-12-09 | 0 (critical) |
| T9 | Prototype the wrapping animation in Flutter | 5 | 2026-12-03 | 2026-12-09 | 0 (critical) |
| T10 | Write the test plan | 3 | 2026-12-03 | 2026-12-07 | 2  |
| T13 | Plan increment 1 and order the backlog | 1 | 2026-12-10 | 2026-12-10 | 0 (critical) |
| T14 | Build the level engine and the paper-area check | 7 | 2026-12-11 | 2026-12-21 | 0 (critical) |
| T15 | Build the level screen with the paper inputs and messages | 7 | 2026-12-11 | 2026-12-21 | 0 (critical) |
| T16 | Create levels 1-4 (rectangular paper) | 3 | 2026-12-11 | 2026-12-15 | 4  |
| T17 | Set up the automatic APK build on GitHub | 4 | 2026-12-11 | 2026-12-16 | 3  |
| T18 | Write the unit tests for the paper check | 4 | 2026-12-11 | 2026-12-16 | 3  |
| T19 | Integrate and build APK 0.1 | 2 | 2026-12-22 | 2026-12-23 | 0 (critical) |
| T22 | Collect pupils' feedback on APK 0.1 | 2 | 2026-12-24 | 2026-12-25 | 3  |
| T23 | Build the round-paper check (radius) | 3 | 2026-12-24 | 2026-12-28 | 0 (critical) |
| T24 | Create levels 5-8 (round paper) | 3 | 2026-12-24 | 2026-12-28 | 5  |
| T25 | Build the wrapping animation | 6 | 2026-12-24 | 2027-01-04 | 2  |
| T26 | Build the level map, stars and saved progress | 5 | 2026-12-30 | 2027-01-06 | 0 (critical) |
| T27 | Add Khmer and English text with a language switch | 5 | 2026-12-24 | 2026-12-31 | 3  |
| T28 | Write the integration tests | 3 | 2026-12-28 | 2026-12-31 | 3  |
| T29 | Integrate and build APK 0.2 | 1 | 2027-01-08 | 2027-01-08 | 0 (critical) |
| T32 | Build the box and cylinder surface check | 4 | 2027-01-11 | 2027-01-14 | 1  |
| T33 | Build the box view with its unfolded paper (net) | 5 | 2027-01-11 | 2027-01-15 | 0 (critical) |
| T34 | Create levels 9-12 (rectangular box) | 2 | 2027-01-11 | 2027-01-12 | 0 (critical) |
| T35 | Create levels 13-15 (round box), only if time allows | 2 | 2027-01-13 | 2027-01-14 | 0 (critical) |
| T36 | Add hints and the tutorial | 4 | 2027-01-11 | 2027-01-14 | 1  |
| T37 | Play-test APK 0.2 with 5 pupils | 3 | 2027-01-11 | 2027-01-13 | 2  |
| T38 | Integrate and build APK 0.3 | 1 | 2027-01-18 | 2027-01-18 | 0 (critical) |
| T41 | Run the acceptance tests and fix the bugs | 3 | 2027-01-19 | 2027-01-21 | 0 (critical) |
| T42 | Set up the download website on the VPS (Nginx) | 3 | 2027-01-19 | 2027-01-21 | 0 (critical) |
| T47 | Write the final report | 4 | 2027-01-15 | 2027-01-20 | 0 (critical) |
| T43 | Write the user guide in Khmer and English | 2 | 2027-01-21 | 2027-01-22 | 0 (critical) |
| T49 | Prepare the slides and rehearse | 3 | 2027-01-19 | 2027-01-21 | 0 (critical) |
| T44 | Publish APK 1.0 and update the code and demo links on gicitc.com | 1 | 2027-01-22 | 2027-01-22 | 0 (critical) |
| T48 | Record the demo video | 1 | 2027-01-22 | 2027-01-22 | 1  |
| T50 | Schedule reserve (owned by the PM), last day before the code freeze | 1 | 2027-01-25 | 2027-01-25 | 0 (critical) |

**Critical path:** T2 → T3 → T4 → T6 → T11 → T13 → T14 → T19 → T20 → T23 → T26 → T29 → T30 → T33 → T38 → T39 → T41 → T44 → T45 → T50 → T51 (41 working days from 2026-11-26 to 2027-01-25).

- Tasks that run in parallel with the same length are critical too: in Design every task except the test plan; in increment 1 the level engine and the level screen; in release the tests, the download site, the user guide and the slides.
- **Near-critical** (1 day of float): the surface check, the levels 9-15, the hints, the final report and the demo video. A one-day slip makes them critical.
- **Resource levelling:** Ang Panha does the round-paper check before the level map (one person cannot do both at once), Nget Darapich writes the report before the user guide, and Keo Chanponlork prepares the slides before publishing the release. Nobody has two tasks on the same day.
- **Compression options** if a task slips: first remove a discretionary link (for example start the download site before increment 3 is delivered), then drop the levels 13-15 (a Could have), then use the reserve.

## Risks

| Risk | Chance | Impact | What we do |
|---|---|---|---|
| A member is ill or leaves the team | Medium | High | Two members know each part; the code is pushed every day |
| The wrapping animation takes longer than planned | Medium | High | Prototype it in the Design week (T9); if it is too slow, use pre-drawn images with a simple animation |
| A level has a wrong answer (maths error) | Medium | Medium | A second member checks each level; unit tests check every level's answer |
| The box-surface levels are late | Medium | Medium | Paper levels first (increments 1–2); the levels 13-15 are dropped first |
| Work is not finished before the code freeze (2027-01-25) | Medium | High | Release planned on 2027-01-22 with one day of reserve; nothing new after increment 3 |
| Exams of other courses in January | High | Medium | Each member marks their days away on the plan; the largest work is in December |
| iOS install outside the App Store is limited | High | Medium | Choose the method before the release and test on a real iPhone; Android first |
| The VPS is down on the presentation day | Low | High | The APK is also on GitHub, and a phone has the game installed |

## Changes to the plan

| Date | Change | Why |
|---|---|---|
| 2026-11-23 | First plan (sample tasks) | |
| 2026-11-30 | Sample tasks replaced by Geometry Game tasks; sprints renamed increments, each delivering an APK; levels changed to wrapping paper and the surface of boxes | The teacher explained that the player finds the size of the wrapping paper from the surface of the present, and that the life cycle is incremental |
| 2026-11-30 | All work moved to finish by 2027-01-22; final presentation in the week of 2027-01-25 (to be confirmed) | The teacher said everything must be finished before the presentation; code and demo can only be changed until 2027-01-25 on gicitc.com |
| 2026-11-30 | Links between the tasks (finish-to-start, mandatory or discretionary), critical path, float, resource levelling and a visible reserve added; dates computed from the links | Chapter 05 of the course and the teacher: some tasks start only when the previous ones finish, others run in parallel |
| 2026-12-24 | Levels 9–15 start from the volume of the box: the player finds its sizes, then its total surface | Decision on the project scope, to match the Figma mock-up |
