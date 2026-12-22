# Proposal: wrapping paper in rolls (not in the game)

Author: ANG PANHA · Reviewed by: KUOCH CHYHANG · 2026-12-09 · Status: dropped

## The idea

The pupil does not type a length and a width. They pick a roll of wrapping paper
of a fixed width (10, 40 or 70 cm) and type how long to cut it. The sheet is
`roll width × cut length`, and the cut itself has bounds (`minCut`, `maxCut`)
that stand for what a shop will cut.

It matched a real shop better than typing two sides, and it let the pupil reach
the same area in more than one way, which the area rule allows (TEST.md, D2:
only the area counts; A-05: another shape with the same area is right).

## How it was executed

`LevelSession` for wrapper levels, in `lib/gameplay/level_session.dart`:

- `selectRoll(roll)` then `cut(length)`; results `right`, `tooSmall`, `tooBig`,
  `tooShort`, `tooLong`, `invalidLength`.
- Cut bounds are checked before the area, so a sheet with the right area from an
  absurd cut is refused: 40 cm roll cut to 0.375 cm is 15 cm² but is not a cut
  anyone makes.
- `isSolvable` worked out at load: a roll counts when the legal cut range and
  the ±0.01 cm² band overlap. A diagnostic for the level data, never shown to
  the pupil.
- Carried the rules that stood up in review: the 0.01 cm² allowance, wrong
  answers counted for the hint after two, bad input never counted as an answer,
  play status derived from play only, nothing changes after the level is cleared.
- 19 tests, with level 1 as the fixture (surface 15 cm², rolls 10/40/70 cm, cut
  between 1 and 100 cm), including the area-correct illegal cut, the tolerance
  and the roll that cannot reach the surface.
- Level 1 needed `rolls`, `minCut` and `maxCut` in `assets/levels/level_01.json`,
  and `Wrapper` needed to carry them.

## Why it was dropped

- US-02, LEVEL_DESIGN and the mock-up all have the pupil type a length and a
  width; level 1's designed answer is 5 × 3 cm.
- With those rolls the only answer for level 1 was the 10 cm roll cut to 1.5 cm,
  so 5 × 3, the tutorial example and case A-01 could not happen.
- `tooShort` and `tooLong` are two results nobody designed and they had no
  English or Khmer message text.
- The roll data made the level file disagree with LEVEL_DESIGN.
- Levels 5–8 (round paper) have no roll equivalent: the idea only covered
  rectangle paper.

## What the game does instead

`LevelSession.check({length, width, radius})` against the surface shown in the
level, with `PaperResult` = `right`, `tooSmall`, `tooBig` or `invalidInput`.
The paper shape comes from a new `kind` field on the level (`rect_paper`,
`round_paper`, `box_surface`, `cylinder_surface`, the wire names from the level
design), `Wrapper` is an empty marker again, and reading what the pupil types
(`2,5`, Khmer numerals, spaces) is engine logic in `parseMeasurement`.

## Not in source control

The prototype — the session, its 19 tests and a README with the steps to pull
it back — is in `.local/proposed-code/`, which `.gitignore` keeps out of git.
This page is the only tracked record of the idea.
