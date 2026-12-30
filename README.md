# Flutter Framework Learning Repository

A bilingual (English–Bangla) learning repository for Flutter and Dart, with
supporting full-stack material for Firebase, PostgreSQL, backend APIs, testing,
security, and DevOps.

## Repository Map

- `lib/00.Fundamentals/`: Dart/Flutter entry point, widget structure, and app-shell fundamentals.
- `lib/01.MaterialApp/`: Material widgets, layout, styling, input, selection, interaction, and navigation lessons.
- `lib/02.CupertinoApp/`: Cupertino widgets, layout, controls, dialogs, and navigation lessons.
- `lib/03.AdaptiveApp/`: platform detection and adaptive UI lessons.
- `lib/main.dart`: the package's runnable sample application entry point.
- `docs/`: repository architecture, setup, learning standards, syllabus, and authoring guidance.
- `backend/`: PostgreSQL-backed API structure, migrations, seeds, and tests.
- `firebase/`: Firebase rules and safe configuration templates.
- `test/`: automated Flutter tests.
- `assets/`: images, icons, fonts, and JSON resources.
- Platform folders (`android/`, `ios/`, `linux/`, `macos/`, `web/`, `windows/`): Flutter platform runners.

## How the Learning Files Work

Most Dart files under the four numbered `lib/` learning modules are
standalone lesson examples. They are not imported together into one application;
open or copy one lesson at a time when practicing. The package-level app starts
from `lib/main.dart`.

## Lesson Standard

A substantial lesson should include the concept, relevant API/constructor
parameters, a runnable example where applicable, English and Bangla explanation,
common mistakes, and practice tasks. See
[docs/LEARNING_SYSTEM.md](docs/LEARNING_SYSTEM.md) and
[docs/STRUCTURE_AND_NAMING.md](docs/STRUCTURE_AND_NAMING.md).

## Local Verification

```bash
flutter pub get
flutter analyze
flutter test
```

Never commit passwords, private keys, JWT secrets, service-account files, or
production credentials.
