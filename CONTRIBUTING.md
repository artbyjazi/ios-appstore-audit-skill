# Contributing

The rejection database is the part of this skill that only the community can
keep alive. If Apple rejected your app for something that is not covered here —
or covered wrongly — a PR is genuinely useful.

## Adding a rejection pattern

The most valuable contribution. One PR per pattern, please.

1. **Add the rule to `app-store-approval/references/rejection-db.md`** under the
   right guideline, in the existing shape:

   ```markdown
   ## 5.1.1(v) Account Deletion
   **Rule.** <what Apple requires, in one or two sentences>
   **Detect.** <what it looks like in a codebase>
   **Fix.** <what makes it pass>
   Source: <url>
   ```

2. **Include a source.** An Apple guideline URL, a developer-forum thread, or
   Apple's own rejection text pasted verbatim. Screenshots of a rejection are
   fine as long as the quoted text is in the PR body. "A friend got rejected for
   this" is not enough — this skill tells people what to change in their
   product, so unsourced claims cost real time.

3. **Add detection** to the matching `app-store-approval/scripts/scan_*.sh`, if
   the pattern is statically detectable. Keep the scripts portable:
   - `bash`, POSIX-friendly — these run on macOS, so **no GNU-only flags**
     (`grep -P` in particular)
   - reuse the helpers in `_common.sh` (`src_grep`, `any_grep`, `finding`)
   - pick the severity honestly: **HARD BLOCK** only for deterministic
     upload/review failures; **RISK FLAG** when a human still has to decide

4. **Add both fixtures and a test.** See [tests/README.md](tests/README.md):
   the trigger goes in `tests/fixture-bad/`, the same thing done correctly goes
   in `tests/fixture-clean/`, and an `expect` line goes in `tests/run_tests.sh`.
   A check that fires on everything is worse than no check.

5. **Run the tests:**

   ```bash
   bash tests/run_tests.sh
   ```

## Updating a dated fact

`app-store-approval/references/deadlines.md` carries explicit verification
dates. If a deadline has passed, changed, or a new one is announced:

- update the row and the "verified" date at the top of every file you touched
  (each reference file carries its own **Last verified** line)
- link the Apple announcement, not a news article, where one exists

## Guideline numbering

The 3.1.x numbering has moved repeatedly. Before changing a sub-number, check the
live page: <https://developer.apple.com/app-store/review/guidelines/>. If you are
unsure of a sub-number, cite the parent guideline and say so — a wrong number
sends people to the wrong fix.

## Scope

In scope: iOS and iPadOS App Store review, App Store Connect submission
requirements, and the static signals that predict them.

Out of scope: Android/Play Store, macOS notarization, general code quality,
anything that needs to run the app or call an Apple API with credentials.

## Style

- Findings and reference entries: state the rule, then the detection, then the
  fix. No preamble.
- Keep `SKILL.md` under 500 lines — detection detail belongs in the scripts,
  rule detail in the references.
- No fabricated guideline numbers, reason codes, or rejection text. Ever.
