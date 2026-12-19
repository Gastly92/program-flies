# Build handoff

## What we learned

[Setup](https://github.com/Gastly92/program-flies/pull/2)
and the [Night Shift prototype](https://github.com/Gastly92/program-flies/pull/3)
are complete. The README records the
template pin. TestFlight 0.1.0 (2) let a
player connect the timestamps and relay
log on iPhone. The tapes looked playable
but weren’t. Hints gave too much away.

## Current build — 001 to 002

The [product plan](PRODUCT.md) was approved
in [PR #4](https://github.com/Gastly92/program-flies/pull/4).
[PR #5](https://github.com/Gastly92/program-flies/pull/5)
merged as `fcfe98b`. The installer, fly
transition, File Explorer and read-only
History are playable. Puzzle 002 is
designed but not built.
The taskbar, Start menu, editors and
source puzzles are ideas for later.

[CI](https://github.com/Gastly92/program-flies/actions/runs/50500655081)
passed the simulator playthrough, snapshot,
localization, lint and coverage checks.
[TestFlight](https://github.com/Gastly92/program-flies/actions/runs/50503060182)
uploaded 0.2.0 (3).

## Maintainer playtest — 0.2.0 (3)

The maintainer installed and played the
build on iPhone and likes the direction.
As the designer, they can’t judge the
difficulty of 001. That still needs a
fresh tester.

- One tap for `README.TXT` and two for
  `SETUP.EXE` felt odd at first. Kept
  as the rule: see the product plan.
- 002 read as unfinished. Add a
  temporary end (see the product plan).
- `SOLUTION.TXT` is fine, even though it
  is the game explaining itself.
- `C:\Desktop` holding only a link back
  to File Explorer felt odd. Decided:
  remove the Desktop folder from
  Explorer for now.
- The floppy icon is wrong for an
  `.EXE`. Draw a setup icon.
- The fly transition was loved. Keep it.
- Offline play, sound off, larger text,
  VoiceOver, Reduce Motion and relaunch
  around Finish are untested. Check them
  before release, not before 002.

## Next — build 002

Agreed: 002 is solved by renaming
something. The design below is settled.
Build it in a separate pull request.

Rename arrives through the long-press
context menu, so 002 teaches the menu
too. Delete answers “Access denied”.
Rename inside History does the same.

Chosen: **Flies to Files.** The taskbar
installer sits in `C:\Program Flies`.
Running it fails with a period error
naming a path in `C:\Program Files`.
The player renames the folder and runs
it again. The error never says
“rename”. During the transition the
flies could swap the letters back.

Agreed: the 002 README teaches the long
press, as 001’s taught the double tap.
The menu then shows Rename. The README
says how to look. The error says what
is wrong. Working line: “Some things
only answer if you hold on.”

Set aside for later levels: a file
with two letters swapped in its name, a
wrong extension that hides a picture,
and renaming one file to stand in for
another.

Also decided:

- The solve installs the taskbar, with
  a fly for the Start button and a tray
  clock.
- The fly opens a small menu. It lists
  File Explorer and grows as programs
  are earned.
- The clock shows the phone’s time.
  Pass the clock in, so tests and
  snapshots use a fixed time.
- Every level has a README.
- Documents and folders open with one
  tap, programs with two.
- Filenames stay untranslated, so the
  answer is `Program Files` in every
  language. Ignore case and outer
  spaces. A wrong name costs nothing
  and renames nothing else.

For the build: each new state needs a
`ScreenID`, snapshots and localization.
Typed text must pass
`LocalizationCheck`. Save the solve
before the transition, beside
`desktop.explorer.v1`.

## Still pending — blind playtest

Use TestFlight with a fresh tester when
one is available. Keep this checklist
out of their briefing.

1. Watch without coaching. Can they tell
   which level they are on, discover how
   to open setup, recognize the change to
   002 and find the old files?
2. Then check single versus double taps,
   cancel and retry, relaunch around Finish
   and recovery after the transition.
   Verify the archived wallpaper, files
   and solution. Opening the old installer
   must leave the live desktop intact.
3. Check offline play, sound off, larger
   text, VoiceOver and Reduce Motion.
   Record the build, device, hesitation
   points and anything still untested.

For future builds, offer TestFlight after
merge and upload only when authorized.

## Regression checks

- Keep game state outside SwiftUI.
  `Station` saves `desktop.explorer.v1`
  before the animation. `Volume` uses it
  to unlock Explorer and History together.
  Preserve that receipt across updates.
- Keep Night Shift saves separate. Preserve
  the old keys and seed recipe. An upgrade
  from either prototype save state starts
  at 001 exactly once. Never reset a player
  who already reached 002.
- Test relaunch before Finish, during the
  transition and after it. Repeated Finish
  cannot duplicate a tool or skip a level.
  Test read-only history and offline play.
  When variants appear, test two fixed
  seeds and recovery across updates.
- Exercise the full path in UI tests.
  Cover each visible state in snapshots
  and localization. Freeze animation for
  deterministic captures. Keep all lint,
  coverage and CI gates. Update screenshots
  and support copy with the playable build.
