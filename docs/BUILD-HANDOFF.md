# Build handoff

## What we learned

[Setup](https://github.com/Gastly92/program-flies/pull/2)
and the [Night Shift prototype](https://github.com/Gastly92/program-flies/pull/3)
are complete. The README records the
template pin. TestFlight 0.1.0 (2) let a
player connect the timestamps and relay
log on iPhone. The tapes looked playable
but weren’t. Hints gave too much away.

Keep that build as a reference. The next
prototype starts a new progression. Read
the [product plan](PRODUCT.md) first.
Wait for review and merge of this plan
before changing gameplay.

## Next PR — 001 into 002

Build one complete transition. Stop at a
usable File Explorer on 002. Leave the
second puzzle, taskbar, editors and real
source links for later PRs.

1. Show the two files and numbered 001
   wallpaper. Support opening the note,
   double-tapping setup and the equivalent
   VoiceOver action. Test that a single
   ordinary tap cannot start setup.
2. Implement the fictional wizard, cancel,
   retry and Finish. Keep progress logic
   and the filesystem separate from SwiftUI.
   Persist the new level, installed tools
   and archived evidence together before
   showing the flies and desktop glitch.
3. Open History on 002. Verify that the
   original wallpaper, files and solution
   record match the player’s 001. Inspect
   setup safely. Return to the live desktop
   without losing progress.

## Verification before expanding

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
- After merge, offer the TestFlight upload
  and wait for authorization. Check an
  actual iPhone with sound off, larger text,
  VoiceOver and Reduce Motion. Record what
  passed and what remains unverified.
- Ask a fresh tester to play without help.
  Can they identify their level, discover
  setup, tell that they advanced and find
  the old files? Record where they hesitate
  before designing the next puzzle.
