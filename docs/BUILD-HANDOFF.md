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
History are playable. Puzzle 002 is open.
The taskbar, Start menu, editors and
source puzzles are ideas for later.

[CI](https://github.com/Gastly92/program-flies/actions/runs/50500655081)
passed the simulator playthrough, snapshot,
localization, lint and coverage checks.
[TestFlight](https://github.com/Gastly92/program-flies/actions/runs/50503060182)
uploaded 0.2.0 (3). Installation and
physical playtesting remain unverified.

## Next — blind iPhone playtest

The maintainer works from an iPhone.
Check for feedback on this build before
starting another puzzle. If none exists,
use TestFlight with a fresh tester. Keep
the checklist below out of their briefing.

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

Discuss the results with the maintainer
before deciding what 002 should teach.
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
