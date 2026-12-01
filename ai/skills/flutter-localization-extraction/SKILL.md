---
name: flutter-localization-extraction
description: 'Extract hardcoded inline text from a Flutter widget into module-specific ARB localization files and replace it with a generated localization call. Use after finishing a widget with literal strings (Text("..."), labels, tooltips, hints, semantics), or when asked to localize/internationalize a widget, add ARB keys, or clean up hardcoded strings.'
---

# Flutter Localization Extraction

Scope: user-facing strings in one widget file. Not for logs, analytics event names, asset paths, keys, route names or identifiers.

## Repo facts

- Each package owns its l10n: `l10n.yaml` (`output-class: <Module>Localizations`) and `lib/l10n/<module>_en.arb` + `<module>_hu.arb`.
- Access: `<Module>Localizations.of(context).key` from `package:<module>/l10n/<module>_localizations.dart`. Only core has a shortcut, `context.coreL10n.key` (`packages/core/lib/src/presentation/view/util/app_context.dart`).
- Keys are `camelCase` with a feature/screen prefix (`timerTitle`, `profileDeleteTitle`); generic short strings have none (`okay`, `close`).
- Countable strings use ICU plurals like `minutesPlural` / `minutesPluralWithNumber` in `core_en.arb`, never `count == 1 ? ... : ...`.

## Procedure

1. Read the target widget fully. Collect every literal that reaches the user: `Text`/`Text.rich` spans, `tooltip`, `hintText`, `labelText`, `semanticLabel`, dialog/snackbar `title`/`content`, button text, `AppBar` titles, UI error messages.
2. Infer the owning module from the path (`packages/modules/practice/timer/...` -> `timer_en.arb`) and confirm the module/ARB file with the user before writing; a string may belong in core instead.
3. Reuse first: search the module's `*_en.arb` and `packages/core/lib/l10n/core_en.arb` for the same or near-identical value; reuse that key (importing `CoreLocalizations` for a core match).
4. Add each new key to `<module>_en.arb`, named consistently with sibling keys. Placeholders (`{count}`, `{name}`) get a `@key` metadata block only if the file already documents placeholders that way; follow the file's style.
5. Add the same key to `<module>_hu.arb` with a real Hungarian translation, not a copy of the English.
6. Replace the literals: `context.coreL10n.key` inside `packages/core`, otherwise `<Module>Localizations.of(context).key` plus its import.
7. Run `flutter gen-l10n` in the package (`melos run codegen:l10n` only when many packages changed) and commit the generated files.
8. Analyze the package: getters resolve, no unused imports, and no user-facing literal remains in the widget.
