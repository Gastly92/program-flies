# Product plan

## The game

**Program Flies** combines the “something is
off” feeling of *The Exit 8* with the
inspect-everything riddles of *Notpron*. A
recurring fictional desktop gives players
something familiar to compare against.
Noticing the anomaly is the start; following
it to an answer is the puzzle. Use the
late-’90s Windows feel as inspiration, not as
a UI or asset pack to copy. Create original
icons, sounds, names, and art.

## Player loop

1. Return to a familiar desktop and notice a
   detail that doesn't belong.
2. Follow it across fictional files, file
   details, images, audio, or terminal
   output. Tapping and opening things should
   feel natural on iPhone. Don't
   automatically highlight the tool or object
   that contains the clue.
3. Use the evidence to enter an answer or
   take an in-world action. Wrong guesses
   should not erase progress.
4. Advance and return to the desktop. Give
   players an opt-in hint ladder before
   offering an explicit solution.

Prototype one level before building ten. For
example, a familiar folder now contains a
recording with a timestamp later than the
machine's shutdown. The player compares the
file details with a log to identify a
transmission. The times and identifier can
vary; the reasoning should stay the same.
This is a prototype prompt, not a committed
launch level.

## v1 scope

- Ten levels. The first two teach looking and
  inspecting, the next six introduce distinct
  ideas, and the last two combine familiar
  tools. Add more after launch.
- Start with a small desktop, file
  browser/viewer, and a simulated terminal.
  Only add a tool when a puzzle needs it.
  Commands read or change fictional game
  state only; no shell, real network, or
  device-file access.
- Play offline with no account or backend.
  Save progress and the player's puzzle seed
  locally. A restart of the app should never
  reroll the clues.
- Keep the retro visuals legible: tap-sized
  targets, accessible labels, and clues that
  don't rely on color or sound alone.

## Answers and replay

Support per-player variants where they
improve the puzzle. Derive the visible
evidence and accepted answer together from a
saved local seed, stable level ID, and
explicit content version. Make variants
consistent on relaunch and existing saves
compatible when adding levels. Different
players should be able to share a hint about
the method without necessarily giving each
other the answer. Do not promise globally
unique answers.

GitHub Secrets protect workflow inputs; they
cannot make answers secret after those
answers or their validation logic ship in an
offline app. Treat variability as protection
from simple copy-paste walkthroughs, not as
anti-cheat. Revisit server-side validation
only if hiding answers is worth adding an
online dependency.
