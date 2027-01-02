# Program Flies

## What counts as a level?

A level is one numbered state of the same
late-’90s computer. The player always knows
the goal — reach the next number. Figuring
out what to do is the riddle.

Give each wallpaper a clear three-digit
number in a consistent corner. Expose it
to VoiceOver too. The number shows progress.
The programs the player keeps change what
they can do next. A player on 008 can still
use the tools they earned on 002.

Take inspiration from the curiosity that
*Notpron* rewards. Make the desktop itself
worth investigating. A filename, a window
title or a default choice in a dialog can
matter. Use original puzzles, art, sounds
and software names.

## The first two desktops

**001.** Just wallpaper and two icons,
`README.TXT` and `SETUP.EXE`. No taskbar,
Start menu, terminal or hint button.
Tap the text file to read a clue about
clicking twice. Double-tapping the
executable opens a period installation
wizard. Offer an equivalent accessible
Open action.

The wizard welcomes the player to Program
Flies. Pixel flies carry files between
folders as File Explorer installs. Cancel
leaves 001 playable. On the final page,
Finish and Close commit the install
and advance exactly once. Closing before
that page cancels the install.

**002.** The new wallpaper says 002. File
Explorer now opens a filesystem. Leave
the desktop’s own files out of Explorer
for now.
The 002 solve is a rename. No answer box.
The flies leave the taskbar's installer
on the desktop, and it cannot find
`C:\Program Files`.
It installs the taskbar: a fly where the
Start button would be, and a clock in
the tray. Both must work. Filenames are
never translated.
The [build handoff](BUILD-HANDOFF.md)
has the agreed design.

## Crossing the boundary

On a solve, the display briefly glitches.
Flies scatter pieces of the old desktop
and reassemble them into the new one.
Windows clear and the next number settles
into view. No victory screen or extra tap.
Strips of the old scene lift away, each at
a moment of its own, as the flies cross in
waves. Every level changes the same way.
With Reduce Motion, cut directly to the
new desktop. Announce the new level to
VoiceOver. Avoid flashing in either mode.

Save before the effect. If the app closes
mid-transition, reopen on the new level
with its tools intact. Wrong
guesses and canceled actions cost nothing.

## Going back

A tap on the level's badge lists every
level reached. A tap on one goes
straight there, back or forward, and
asks nothing. On 001, before anything is
solved, the badge does nothing.

The list is a grid of three by three to a
page, so it never has to scroll. It opens
on the page of the level showing. Pages
turn with a swipe or the arrows under
them. Every level reached shows its
picture, the one not yet solved too: it
has been seen. A solved one has a check.
Later ones are empty places with no
number. The one showing is marked.

**Visiting.** A solved level is a place.
It shows today's computer on the old
desktop: that level's wallpaper, number
and README, with the taskbar, the menu
and every program earned since. Its
used installer is gone. There is one
game, wherever the player stands: what
the level in play needs can be done from
any desktop, and the next level then
comes up on its own. A relaunch finds
the desktop the player was on.

A mark sits beside the badge, top left
and in its style: a check and "Solved".
The level in play has none. A tap on it
says the level is solved, and offers
Play Again and All Levels, the same
list: a way back for someone who is
stuck there.

**Playing again.** Play Again starts
that level as it was first found:
unsolved and playable, with the ones
before it solved. Solving it leads on
to the next. It saves nothing, so the
game itself waits where the player left
it. Only the flies, their names and
Notepad's page are the same. The mark
then reads "Replay", and offers Stop
Replay, which goes back to the game.

While a level is played again, the list
says so in words. Earlier levels can be
visited inside the replay. Later ones
keep their pictures, dimmed and with a
lock: a tap on one asks whether to stop
the replay and go there. Stop Replay is
at the foot of the list. A replay that
catches up with the game ends there.

Start Over is at the foot of the list
otherwise. It is the only thing that
erases the save, and it asks twice. It
is there for testing, and goes before
the game ships: playing a level again
is then the only way to reset one.

This replaces `C:\History`, which kept
each finished level's wallpaper, README
and a `SOLUTION.TXT`, read-only. One
way back is enough, and each new level
no longer needs a set of History
screens. A later puzzle that needs an
old file gets it put on the disk then.
A used installer is gone with its
level.

## Growing the computer

Aim for ten introductory levels in v1.
Teach one interaction at a time, then
combine familiar tools and revisit earlier
evidence. Keep learned behavior consistent.
The game is Program Flies, so the early
levels each install a program, and the
puzzle is what stops Setup. Later ones
can use what is already there. Avoid a
universal answer box.

Possible later additions, in no fixed order:

- More flies for the jar, and a use for
  it. The list of levels is the way
  back for flies missed on earlier
  desktops.

- Run… in the taskbar's menu.
- File properties, a terminal and tools
  for inspecting text and file formats.
- A photo editor with contrast, inversion
  and channel controls. An audio editor
  with playback, reversal, speed controls
  and a waveform. Let players experiment
  on game files directly on iPhone.

Only show controls that work. A recording
that looks playable should play. Provide
an equivalent way to uncover clues without
relying on hearing or color alone. Use
readable type and generous tap targets.
Skip the prototype’s answer ladder. If
hints return, nudge observation without
naming the required action or answer.

## What each level teaches

Every level teaches one new skill and
installs one program. The next level
need not use that program: a tool that
waits keeps the player guessing. The
README always points at the real
problem. The first 10 to 20 levels set
up the computer and show the player
around, one easy thing at a time. Built
so far:

| Level | Skill | Installs |
| --- | --- | --- |
| 001 | Open | File Explorer |
| 002 | Rename | Taskbar |
| 003 | Delete | Recycle Bin |
| 004 | Restore | Fly Sweeper |
| 005 | Restart | Notepad |
| 006 | Scroll, copy, paste | Robot (activated) |
| 007 | Close windows | A virus |
| 008 | Answer a quiz | Paint |
| 009 | Look it up | Screen saver |

The antivirus stays installed: the
computer has a villain now, and no level
is about removing it yet. Most players
should get through the first ten levels
easily, so puzzles that need an earlier
level come after them. 010 is the first
that does: see
[the present](ideas/level-010.md). More
ideas wait
in [docs/ideas](ideas/README.md). The
maintainer approves each level's design
before it is built. No second typo to
fix, no Find, and no sound for now.

## A README on every desktop

Each level starts with a `README.TXT`
on its desktop. It gives a place to
begin, never the action or the answer.

## Period details

Programs install under one folder on
`C:`, each in its own subfolder. Here
the folder begins as `C:\Program Flies`
and is renamed on 002. Each installed
program has its own folder and EXE,
and the folder holds nothing else.
Installers are never in it: the flies
leave each one on the desktop of the
level that needs it, and it is gone on
the next.
Open an installed tool from its EXE
or the taskbar. The taskbar and the
antivirus have no window of their own:
their EXEs answer that they are already
running. So does File Explorer's, which
only Explorer can show: opening a second
one, as Windows did, was confusing. The
wizard can show the destination, as
installers of the time did.

A floppy disk reads as a drive or as
Save, not as a program. Give `SETUP.EXE`
an original setup icon: a computer with
a software box. Other programs get
their own icons.

## Opening things

Documents and folders open with one tap.
Programs need two. That rule starts on
001 and holds everywhere, in Explorer
too. On the desktop, holding shows the
context menu, whose Open is the
accessible route to both. A ring fills
around the picture while the player
holds, so the hold is something they
can see working. The ring waits a
quarter of a second, so a plain tap
never flashes it.

Nothing inside a window is for holding:
the menu would replace the window, and
toolbars have the same actions. No
level may depend on finding the hold.
File Explorer’s toolbar has a
Properties button for the open folder,
in plain sight. Properties shows a
name, type, size and share of the
disk, and says so when something is
read-only. The name is a field where
it can change. Holding a desktop icon
offers Properties too. So does a tap
on the path under the toolbar: the
folder's name shows there, so a player
who spots it reaches for it first.

Menus look like menus. A hold opens a
plain list with the held thing named
on top. A tap anywhere else shuts it.

Inside the computer the words are the
computer’s: a README says “click”.
Outside it, on the support page and the
App Store, the word is “tap”. No arrow
follows the finger: 0.3.1 tried one and
it added nothing.

## The programs menu

The fly on the taskbar lists what is
installed: File Explorer, then the
Recycle Bin, Fly Sweeper, Notepad and
Paint as they are earned. An update that
waits shows under them, after a line.
The menu is sorted by name, and so is the
programs folder.
Starting over is not in the menu: it
is at the foot of the list a tap on the
level's badge opens (see Going back).
From 011 the menu has a group: a tap on
Games shows Fly Sweeper and Solitaire in
the menu's place, under a line that
leads back. See
[the present](ideas/level-010.md).

## A clear desktop

The desktop holds the README and only
what its level needs: the installer the
flies left, or the bin on 004. From 003
on, every program is in
the taskbar's menu instead. 003's README
says where File Explorer went.

## The desktop stays

The level number sits top right and the
icons in one centred column on the
wallpaper. A window opens over them,
as on a real desktop, and follows its
title bar, so whatever it covers can be
uncovered. It stays wholly on screen
whenever it fits, also when the
keyboard takes room. A window too long
for the screen scrolls inside itself.
Closing it puts the next one back where
windows start. One window at a time for
now; several can come later.

## The fly

Setup leaves one fly on 002’s desktop,
tugging at an icon. The README says
flies get into everything, even names:
a nudge toward the misspelt folder. The
fly is a thing to hold for those who
try. Open, or a tap, shoos it to
the other icon, or to the other side
when there is only one. Rename names it
and the name is saved. Capture, where
other files have Delete, takes it off
the desktop for good. Nothing announces
it: `C:\FLY.JAR` simply appears in
Explorer with the fly inside, under
its name. The level never requires any
of that. A fly left alone stays, and
follows to later desktops.

## The full disk

003 installs the Recycle Bin. Its
installer is on the desktop, but Setup
says the disk is full. The
flies have left a temporary file in
`C:\TEMP` that fills what was free.
Neither is there on 002: the folder
arrives with 003 and stays, empty
again from 005 on. Properties shows
the disk and each file’s share of it.
Deleting the file is the solve, and
the first delete that works. Nothing
catches it: the Recycle Bin arrives
only afterwards, on 004.

## The tidy flies

004 installs Fly Sweeper, but its setup
is not on the desktop. The
README says the flies have started
cleaning up, badly. The Recycle Bin on
the desktop looks full: `SWEEPER.EXE`
is inside, with where it came from.
What stops Setup is that Setup is
gone, so no error opens the level. A
program in the bin cannot run and says
so in character. The bin shows the full
path it was thrown away from,
`C:\TEMP\SWEEPER.EXE`. Restore, on the
bin's toolbar, puts it back there, and
the bin empties: the player goes to
File Explorer to find it, in the folder
003 already led to, and runs it from
there. Then it installs as usual. Of
course the flies threw it away: it is
the game that catches them.

Restore is the bin's first verb. Empty
waits for a level of its own. Nothing
else can be thrown away yet.

## Fly Sweeper

A small logic game about this computer:
the board is its disk, and six flies
hide behind the squares. An open square
counts the flies next to it. Look opens
a square, Trap marks one. A trap on
every fly wins.

It should feel fair and calm:

- Every board can be worked out without
  a guess, whatever the player opens.
- Looking at a fly ends the game and
  shows where they all were. That is
  fair, as nobody had to guess. New Game
  deals again. There is no timer.
- Counts are numbers, never only a
  color. VoiceOver reads each square's
  place and what it shows.
- Every square fits a finger, so there
  is no hold: Look and Trap are buttons.

A number with more traps next to it than
flies gets a thick border, and the line
under the board says so. It does not
say which trap is wrong.

It is only there for fun, an extra for
the curious, and no level needs it. The
flies on the board are some flies, not
all of them. The first win, once only,
puts one of them in `C:\FLY.JAR`, next
to the fly of 002 if that was caught.
The win says only that one of the flies
did not get away: the jar is the
player's to find, for a later level.
Flies are numbered like levels:
`FLY_001.EXE`, then `FLY_002.EXE`, so a
gap shows one is still out there.
Properties says where each was caught
(From: Desktop, From: Fly Sweeper), and
takes a new name. New Game deals again
for as long as the player likes.

Nothing counts the traps left, so a
board can be worked out from its numbers
alone. A third button, Flag, marks a
square the player is unsure of. It
changes nothing: it is only a note.

## The waiting update

005 has a README on its desktop: updates
are ready, but cannot be installed while
everything is running. The level starts
with windows left open: File Explorer and
the Recycle Bin, minimized, so it shows
only on the taskbar. Fly Sweeper stays
shut: a game left under way read as the
thing to solve. The taskbar's menu has a
new last line, “Restart to install
updates”. The full label matters:
“Restart” alone could sound like losing
progress. It refuses until every window
is closed, the minimized one too. The
README never says the word or names the
menu. A relaunch opens the windows again.

The tap is the solve, saved at once. The
screen goes dark, the update installs
with a bar that fills, and 006 comes up
with Notepad. The flies then lift the
dark away to show 006, as on every other
level. Only the made-up computer
restarts. An easy level on purpose: it
teaches closing windows and reading the
taskbar, which 007 builds on.

## Notepad

Text files open in Notepad from 006 on.
Only Notepad's own page can change.
Every README is read-only: it is the
game's voice, and a player could
otherwise erase a level's clue. Each
level brings its own README.

From the taskbar's menu, Notepad opens a
blank, untitled page. Save makes it
`C:\NOTES.TXT`, which Notepad then opens
from there on: a place to keep clues for
the whole game. One page for now.
Deleting it is refused, as it is always
open in Notepad.

Save keeps up to 500 characters
and waits, greyed out, when there are
more, so nothing is cut off unseen.
Nothing needs Notepad before 007.

## The robot by the clock

006 comes up after the restart with a
robot next to the clock. Its balloon
says that your attention is required,
and shrinks to a red dot once anything
opens. Its product key has expired, it
says, and the flies have hidden the new
one: they like the license agreement.
The key is the robot's, not the
computer's, and the flies are virtual,
so they eat no stickers.

That is `C:\LICENSE.TXT`, pages of small
print with the key as its last line.
Only one window opens at a time and the
key is long, so copy and paste, the
iPhone's own, is the easy way across.
Holding the key opens a menu with Copy,
which takes all of it: selecting text
would stop at a dash. Typing it works
too, in any case, without dashes, and
with O for 0 or I for 1. A wrong key
costs nothing.

With its key, the robot is activated: it
was by the clock all along, so nothing
says install. OK sits under the key's
field, in view with the keyboard up,
and is off while nothing is typed. It is
the one place in the game with a box to
type an answer in. Keep it that way for
a good while.

## The robot and the flies

The robot is this computer's Clippy. It
has no name, and never says so. It is a
foil to the flies: they make every mess
and it takes it personally. Over the
levels it slowly gets attached to them:

1. 006: furious. "This is not in my
   manual."
2. 007: it keeps count. "They took
   three. I counted."
3. Later: curious about them.
4. Around 015: it makes excuses.
5. Around 020: it will not have them
   deleted. "I don't see any flies."

It can nudge on later levels, but never
names the action or the answer. If the
player named the fly of 002, it could
use that name. Steps 1 and 2 are built.
On 009 the flies help save it, and on 010
it wonders who did: the start of step 3.

## Several windows

From 0.9.0 each program has a window,
and from 0.10.0 each file its own.
Several can be open at once. Only the
front one answers; a tap on another
brings it forward. Every window closes
with an X on its title bar. From 003
on, each has a button on the taskbar, as
tall as the fly's, and a minimize button
beside its X. Three buttons fit: an
arrow at the end shifts to the next
three, and another shifts back. A tap
on a button offers Minimize and Close,
with Restore for a minimized window and
Bring forward for one behind. No
holding: 0.9.0's hold was hard to find.
A message or a menu goes when anything
else opens. Deleting a file closes only
that file's window.

Close from the taskbar is the window's
own Close. So on 007 the pop-up that
asks first still asks, and the two with
a way out of their own only come
forward.

## The disk adds up

The disk holds 64 MB. What is used is
the files in `C:\`, the files on the
desktop, the Recycle Bin and the
installed programs. Each installed EXE
accounts for its size in its folder,
so it is counted only once.
Installing the Recycle Bin
takes exactly what its Setup asks for.
A text file weighs a byte a letter, and
what Notepad saves weighs what was
typed. Properties of the disk shows
capacity, used and free.

## Icons keep their place

Desktop icons sit in cells of one size,
so an icon is in the same spot on every
level. A long name takes two lines. The
robot sits in the clock's box, apart
from the programs' buttons. The clock
keeps one width, whatever it shows, so
the robot never moves.

An installer's window has one height
from its first page to its last, with
its last button in one place. So has every
window the player pages through: the
wizard's, the robot's while it wants its
key, and Start Over's two questions.

The taskbar hides while the keyboard is
up, to leave the window room.

## Between levels

The flies carry the old scene off in
a second. It must feel snappy: a
slow phone skips frames, and never takes
longer.

## The free antivirus

007 starts with a README and an
installer on the desktop,
`FREE ANTIVIRUS.EXE`. The flies
found an antivirus, and it was free. It
installs like any program. On Finish the
robot says "Virus detected." and nine
windows open, all from the antivirus
itself: nothing comes from the internet,
which the player has not seen yet.

The flies carry three windows away. The
robot counts them. The player closes the
other six, from easy to tricky:

1. Two close with Close.
2. One asks "Are you sure?" first.
3. One has loud buttons that only raise
   a price, and a small quiet one.
4. One has its way out at the end of the
   small print.
5. One has no way out: tap its button
   on the taskbar, then Close.

With the last one closed, 008 begins.
The antivirus is still installed, and
stays: it is the villain.

## The stopped clock

008 starts with a README and Paint's
installer, `PAINT.EXE`, on the desktop.
The clock in the tray shows `--:--`.
The installer refuses: the date and
time are not set. Nothing else is
wrong, and the README says the flies
took the time. From 008 on the clock is
a button. A tap on it opens the Clock
Wizard. Once the clock is set, Paint
installs as any program does, and that
Finish is the solve.

## The Clock Wizard

A setup wizard who is a wizard. He
lives in the clock, takes the player
for an apprentice mage and sets the
clock only for one who passes Magic
101: three questions, each with three
answers to tap. Nothing is typed. To
him, using a computer is magic, so
the questions are what earlier levels
taught:

1. How many clicks wake a program
   (001).
2. The true name of the folder where
   programs live (002).
3. The word that brings a file back
   from the Recycle Bin (004).

An opener about the player's planet
went: not every player is on Earth.

A wrong answer starts Magic 101 again
from the first question, and costs
nothing else. The questions never
change. The last right answer sets the
clock, saved at once, and makes the
player a level 2 mage. He asks them
back for the next level, so a later
desktop can bring a harder lesson.

The mage level is his: it shows only in
his window, never on the wallpaper, so
it is not taken for the desktop's
number. After the pass, a tap on the
clock finds him saying the same. He has
no name and his own look: Microsoft's
helpers of the time included a wizard.

The robot does not believe in him:
"It is a dialog box."

## Paint

008 installs it, and from 009 it is in
the taskbar's menu. Its page is 12 by
12 squares. A finger colors the squares
it passes over, in black, red or blue.
There is an eraser, and Clear. The ink
in use is underlined, not only colored.
The page is not saved: closing the
window keeps it, a relaunch starts a
blank one. No level needs Paint yet.
[Upgrades](ideas/paint-upgrades.md)
wait as an idea.

## The fog

009 is quieter and darker than what came
before: the hills are in dense fog, and
the robot is gone. The antivirus has put
it in quarantine. Every window's title is
"Help", which is the robot calling. The
README says only that it is quiet. Setup
says "Cannot proceed." and never why.

A virus sits where the fly was on the
taskbar. A tap on it opens a terminal
that types a few lines and closes. The
flies have taken their menu back, and
added Help. Nobody says it was them.
Nothing in the terminal is needed. With
Reduce Motion its lines all show at once,
and VoiceOver says the fly is back.

Help is a manual with next to nothing in
it. One page, "Where is everyone?", tells
of a `QUARANTINE` folder next to the
antivirus. `ROBOT.EXE` is in it and
cannot run. Its Properties are silly
ones, and four boxes. Three flip back,
with a word from the robot. The fourth
is Quarantined: untick it, and with OK the
robot is free, and that is saved. Closing
the window instead changes nothing. The
titles come back, the fog lifts and Setup
runs. The robot says that the windows have
their names back, and thanks the player.

When the fog lifts, the windmills are
gone. Nobody mentions that either.

The wizard is still in his clock. He has
noticed nothing, and cares only about
the time. The taskbar's buttons show
icons, so they stay a true guide while
the titles are wrong. Restore is not used
here: that word is the Recycle Bin's.

The robot's box "Likes flies" is off. On
a later level it could be found ticked,
with nobody saying so. An idea, not
agreed.

## The screen saver

009 installs it, and from 010 it is in
the menu. Opening it starts it: flies
drift in the dark. It has no settings. It
also starts by itself after a minute
without a touch, on any screen of 010. A
touch ends it and does nothing else.
With Reduce Motion the flies hold still.
Under VoiceOver it never starts alone,
and the minute starts over when the app
is left.

The app does not keep the phone awake. A
phone set to lock sooner never shows it
by itself, which is on purpose: see
[the idea](ideas/stay-awake.md) for a
later level.

## The birthday

010's wallpaper is a dining room with a
fancy chandelier and a birthday cake, ten
candles on it. A window stretches across
the wall, onto a neon moon and stars that
twinkle. They fade slowly, and hold still
with Reduce Motion. Nobody has said whose
birthday it is. 011 is the same room the
morning after: daylight, the sun where
the moon was, and the candles out.

## The temporary end

While levels are still being added, the
last desktop says so in character, as
*Notpron* once did with its temporary
ends. A player should never wonder if
the build is broken. Make it a real
numbered desktop with nothing to solve.
Later levels replace it without
resetting anyone who reached it.

## A future source-code puzzle

Much later, a clue could lead to the real
Program Flies repository. Imagine comparing
an old desktop file with a line of source
that generated it. Pin the public link to
a full commit SHA and file path. Test it
in Safari on iPhone without a login. Make
the URL easy to copy out of an in-app
browser. Bundle equivalent evidence so
going offline or losing the link never
blocks progress. No external editor needed.

## Saves and boundaries

All installs, commands and files are
fictional. Use only bundled content and
local saves. No shell, device files,
downloaded code, network requirement,
account or backend. A player can choose
to visit a public source link separately.

Where variation helps, derive evidence and
validation together from a saved seed,
stable level ID and content version.
Preserve old versions or their evidence
across updates. Relaunch never rerolls a
clue. Players can share the reasoning even
if their answers differ. Neither uniqueness
nor secrecy is guaranteed. GitHub Secrets
cannot hide answers shipped in the app.
