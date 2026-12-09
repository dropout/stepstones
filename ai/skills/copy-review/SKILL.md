---
name: copy-review
description: 'Review user-facing copy (ARB strings, native permission strings) in one or more packages against the voice guide in docs/VOICE.md, propose before/after changes for approval, then apply them. Use when asked to review, rewrite or align app copy, wording, tone of voice, or microcopy.'
---

# Copy Review

## When to Use

- Reviewing or rewriting user-facing text in a package to match the project voice.
- Not for adding new strings to widgets (use `flutter-localization-extraction`) or for translating.

## Source of Truth

- [docs/VOICE.md](../../../docs/VOICE.md): principles, registers, mechanics, word list. Read it fully before starting.
- If a string needs a rule the guide does not cover, do not invent one: list it under **Open questions** for the user. Rule changes go into `VOICE.md` via the main copy-review thread, not inside a module review.

## Scope Rules

- Review only the packages you were assigned. One writer per package.
- English (`*_en.arb`) only, unless the brief says otherwise. Leave `*_hu.arb` untouched; Hungarian is a later step.
- Skip the support module unless it is your assigned scope; it has its own review.
- Never edit generated files (`*_localizations*.dart`); regenerate.
- Do not rename ARB keys or change placeholders/plural structure unless a plural branch is broken.

## Procedure

1. **Read** `docs/VOICE.md` and every assigned `*_en.arb`.
2. **Find context** for each key: `grep -rn "<key>" <package>/lib` to see the widget it renders in (title, button, dialog, empty state, error). Pick the register (practice or practical) from that context, not from the string alone.
3. **Check consistency** across the app for the same concept: search all `packages/**/lib/l10n/*_en.arb` for duplicate keys or similar values (e.g. `sessionsHistory`, `minutesPlural`, `signOut`) so shared terms end up identical.
4. **Propose** changes as a table grouped by screen, one row per changed key:

   | Key | Now | Proposed | Rule |
   |---|---|---|---|

   `Rule` names the VOICE.md principle or word-list entry. Leave strings that already follow the guide out of the table; give their count instead.
   Add **Open questions** (rule gaps, judgement calls) and **Out of scope findings** (hardcoded strings in widgets, issues in other packages, layout risks like a much longer string in a tight button).
5. **Stop and wait** for the user to approve, edit or reject rows. Do not apply anything before approval.
6. **Apply** only the approved rows to the ARB files. Keep `\n` line breaks only where the layout depends on them (check the widget).
7. **Regenerate and verify**: `flutter gen-l10n` in each package whose `.arb` changed, then `flutter analyze` there. Run the assigned packages' tests if any test asserts on copy (`grep -rn` the old strings in `test/`).
8. **Commit** with `ai/skills/git-commit`, type `style` or `fix`, scope = module (e.g. `style(timer): align copy with voice guide`).
9. **Report** the final table of applied changes, open questions and out-of-scope findings.

## Completion Checks

- Every changed string follows `VOICE.md` mechanics: sentence case, no exclamation marks, American spelling, word-list terms.
- No key, placeholder or plural structure was changed unintentionally.
- Hungarian files and generated files are untouched by hand.
- `gen-l10n` and `analyze` pass in the changed packages.
