# Project plan: Geometry Game

Code-Corp · Final Year Project Team · IT Project Management (I5, 2026-2027 Semester 1)

Keep this file at the root of the repository (or in `docs/`) and update it every week: the weekly progress check compares it with the code. Tick a task when it is done (`- [x]`), and change the dates, the owners and the tasks when the plan changes; write why under "Changes to the plan".

## Goal

A Flutter game for Android and iOS, in Khmer and English. Each level shows a present (a teddy bear, a globe, …) and its size; the player enters the dimensions of the box so that the present fits, and the present goes into the 3D box. Levels go from the area of the bottom of the box (2D) to the volume with the height (3D). See `docs/requirements.md`.

## Team

| Member | Role |
|---|---|
| KEO CHANPONLORK | Project manager, frontend developer |
| ANG PANHA | Software developer |
| CHHEANG HOKLENG | DevOps engineer |
| KUOCH CHYHANG | Backend developer |
| NGET DARAPICH | Full-stack developer |

## Milestones

| Milestone | Date |
|---|---|
| Proposal approved | 2026-12-02 |
| Design reviewed | 2026-12-09 |
| Sprint 1 review | 2026-12-23 |
| Midterm demo | 2027-01-11 |
| Sprint 3 review | 2027-01-25 |
| Release | 2027-02-08 |
| Final presentation | 2027-02-15 |

## 1. Start (weeks 1–2, 2026-11-26 to 2026-12-02)

- [x] Kick-off: roles, repository, task board · 2026-11-26 to 2026-11-27 · KEO CHANPONLORK, ANG PANHA, CHHEANG HOKLENG, KUOCH CHYHANG, NGET DARAPICH
- [ ] Requirements and user stories (area and volume levels) · 2026-11-30 to 2026-12-02 · KEO CHANPONLORK
- [ ] **Milestone: Proposal approved** · 2026-12-02

## 2. Design (weeks 2–3, 2026-12-03 to 2026-12-09)

- [ ] Architecture and level data format (JSON) · 2026-12-03 to 2026-12-09 · ANG PANHA
- [ ] Screen mock-ups: menu, level map, level, result · 2026-12-03 to 2026-12-09 · CHHEANG HOKLENG
- [ ] Level design: 15 presents with sizes and checked answers · 2026-12-03 to 2026-12-09 · NGET DARAPICH
- [ ] 3D experiment in Flutter: a box and a cylinder that grow with the height · 2026-12-03 to 2026-12-09 · KEO CHANPONLORK
- [ ] Test plan · 2026-12-03 to 2026-12-07 · KUOCH CHYHANG
- [ ] **Milestone: Design reviewed** · 2026-12-09

## 3. Sprint 1 (weeks 3–5, 2026-12-10 to 2026-12-23): rectangles

- [ ] Sprint planning and backlog · 2026-12-10 · NGET DARAPICH
- [ ] Level engine: load the levels and check the area · 2026-12-11 to 2026-12-23 · ANG PANHA
- [ ] Level screen: present, inputs, "too small" and "too big" messages · 2026-12-11 to 2026-12-23 · KEO CHANPONLORK
- [ ] Levels 1–4: rectangle bottom (length × width) · 2026-12-11 to 2026-12-23 · NGET DARAPICH
- [ ] Automatic APK build on GitHub · 2026-12-11 to 2026-12-23 · CHHEANG HOKLENG
- [ ] Unit tests for the area check · 2026-12-11 to 2026-12-23 · KUOCH CHYHANG
- [ ] **Milestone: Sprint 1 review** · 2026-12-23

## 4. Sprint 2 (weeks 5–8, 2026-12-24 to 2027-01-11): circles and the 3D view

- [ ] Levels 5–8: circle bottom (radius × radius × 3.14) · 2026-12-24 to 2027-01-11 · NGET DARAPICH
- [ ] 3D box and cylinder view with the present dropping in · 2026-12-24 to 2027-01-11 · KEO CHANPONLORK
- [ ] Level map, stars and saved progress · 2026-12-24 to 2027-01-11 · ANG PANHA
- [ ] Khmer and English text with a language switch · 2026-12-24 to 2027-01-11 · CHHEANG HOKLENG
- [ ] Unit and integration tests · 2026-12-24 to 2027-01-11 · KUOCH CHYHANG
- [ ] **Milestone: Midterm demo** · 2027-01-11

## 5. Sprint 3 (weeks 8–10, 2027-01-12 to 2027-01-25): volume with the height

- [ ] Volume check: right volume and the present fits on each side · 2027-01-12 to 2027-01-25 · ANG PANHA
- [ ] Height input and the 3D box that grows with it · 2027-01-12 to 2027-01-25 · KEO CHANPONLORK
- [ ] Levels 9–12 (box volume) and 13–15 (cylinder volume) · 2027-01-12 to 2027-01-25 · NGET DARAPICH
- [ ] Hints, tutorial and sounds · 2027-01-12 to 2027-01-25 · CHHEANG HOKLENG
- [ ] Play test with 5 pupils · 2027-01-19 to 2027-01-25 · KUOCH CHYHANG
- [ ] **Milestone: Sprint 3 review** · 2027-01-25

## 6. Testing and release (weeks 10–12, 2027-01-26 to 2027-02-08)

- [ ] Acceptance tests and bug fixes · 2027-01-26 to 2027-02-08 · ANG PANHA
- [ ] Download website on the VPS (Nginx) with the APK and IPA · 2027-01-26 to 2027-02-01 · CHHEANG HOKLENG
- [ ] User guide in Khmer and English · 2027-01-26 to 2027-02-01 · KUOCH CHYHANG
- [ ] **Milestone: Release** · 2027-02-08

## 7. Closing (weeks 12–13, 2027-02-09 to 2027-02-15)

- [ ] Final report · 2027-02-09 to 2027-02-15 · NGET DARAPICH
- [ ] Demo video · 2027-02-09 to 2027-02-11 · CHHEANG HOKLENG
- [ ] Slides and rehearsal · 2027-02-09 to 2027-02-15 · KEO CHANPONLORK
- [ ] **Milestone: Final presentation** · 2027-02-15

## Risks

| Risk | Chance | Impact | What we do |
|---|---|---|---|
| A member is ill or leaves the team | Medium | High | Two members know each part; the code is pushed every day |
| The 3D view takes longer than planned | Medium | High | Try it in the Design week; if it is too slow, use pre-drawn 3D images with a simple animation |
| A level has a wrong answer (maths error) | Medium | Medium | A second member checks each level; unit tests check every level's answer |
| The volume levels are late | Medium | Medium | Area levels first (Sprints 1–2); fewer volume levels if needed |
| iOS install outside the App Store is limited | High | Medium | Choose the method before the release and test on a real iPhone; Android first |
| The VPS is down on the demo day | Low | High | The APK is also on GitHub, and a phone has the game installed |

## Changes to the plan

| Date | Change | Why |
|---|---|---|
| 2026-11-23 | First plan (sample tasks) | |
| 2026-11-30 | Sample tasks replaced by Geometry Game tasks; volume levels with the height added | The team decided the game teaches area and volume, with 3D boxes |
