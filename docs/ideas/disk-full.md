# Disk full

Status: Done in level 003.

## Problem

A late-’90s computer with a small disk
filled up fast, and everything slowed
down. The game already shows each item's
share of the 4 MB disk in Properties,
but nothing uses that yet. Delete also
answers “Access denied” everywhere, so
the player has never been able to remove
anything.

## Idea

A level where the disk is almost full
and the computer suffers for it:

- Windows open slowly, with an hourglass
  while the player waits.
- A program the player needs refuses to
  install with a “disk full” error.

The cause is a `C:\TEMP` folder full of
leftover `.TMP` files from earlier
installers. Properties shows the folder
taking most of the disk. These are the
first files the game lets the player
delete. Once enough space is free, the
slowness goes away, the install works
and the player reaches the next number.

History is never part of the cleanup:
its files stay read-only, so later clues
that depend on them are safe.

## Who it helps

Players who have learned Properties and
are ready to use it as a tool, not just
a window to read. It also teaches that
Delete can work, which later levels can
build on.

## Open questions

- How slow is slow? It has to be
  noticeable without making the level
  tedious, and should respect Reduce
  Motion and VoiceOver (announce “Please
  wait” rather than only showing an
  hourglass).
- Does the player have to delete every
  `.TMP` file, or just enough to fit the
  install? Is a partial cleanup a
  silent fail or a clearer message?
- Should deleted files go to a Recycle
  Bin first, so the level also
  introduces that?
- Which program fails to install, and is
  it something the player wants, like a
  new tool?
- Should some `.TMP` files hold
  something interesting, so a careful
  player looks before deleting?
- Does History keep a copy of the full
  `C:\TEMP` as it was?
