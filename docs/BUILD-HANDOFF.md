# First build handoff

## 1. Import the iOS template

Open a new PR against this repo’s
`main` after the planning PR merges.
Do not create a second repository.

Follow “Into an existing repo” in
[the template’s new-app guide][guide].
The checked reference is `v2.4.2`.
Verify the current stable release
when you start and record the tag
and commit used. Import with
`git archive` from a separate clone.
Check collisions with README.md,
AGENTS.md, CLAUDE.md, and REVIEWING.md
before extracting. Keep the project
docs and fold app-specific guidance
back into the generated files.

Keep the upstream import and the app
rename in separate commits. Use:

```sh
.github/scripts/setup-app.sh ProgramFlies
```

- Display name: **Program Flies**.
- Internal target: `ProgramFlies`.
- Proposed bundle ID:
  `com.gastly92.programflies`.
  Verify before registering with Apple.
- Replace any sample branding and
  misleading sample privacy claims.
  Keep the product and handoff docs
  linked from the final README.
- Keep template CI, lint, localization,
  test coverage and snapshot checks.
  Run the template’s applicable local
  checks and report CI on the PR head.
- Follow the guide for snapshot app
  access and Pages. Set up protection
  for CI Gate and Snapshots only after
  the checks exist. Report which
  settings still need the maintainer.
- No signing, Apple credentials, or
  TestFlight upload in this setup PR.
  Do not weaken a gate to get green.

## 2. Build one playable level

Open a separate prototype PR after the setup
PR. Build the player loop from the [product
plan][product]: familiar desktop, one subtle
anomaly, inspectable evidence, a riddle
answer, and progression. Keep the fictional
filesystem and answer validation separate
from SwiftUI. Support only the terminal
commands that this level needs.

- Test a fixed seed for repeatability and a
  second seed for coherent variation; each
  variant must solve against its own clues.
  Cover wrong answers, intended answer
  normalization, relaunch before and after
  solving, and saved progress.
- Test the path from the first screen through
  a solve on a physical iPhone. Check that
  the clue reads at phone size without an
  accidental visual giveaway, and that
  tapping, terminal entry, and hints work.
  Record what was and wasn't verified.
- Have a tester try the level without a
  walkthrough before designing the other
  nine. Keep the first gameplay PR offline;
  no real command execution, accounts,
  backend, or answer secrets.

[guide]: https://github.com/Gastly92/ios-template/blob/v2.4.2/docs/NEW-APP.md#into-an-existing-repo-for-claude
[product]: PRODUCT.md
