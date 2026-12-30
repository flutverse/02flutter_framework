# Flutter Framework Learning System

## Purpose / উদ্দেশ্য

This repository is a bilingual learning system for Flutter and Dart, with
supporting full-stack material for Firebase, PostgreSQL, backend APIs, testing,
security, and DevOps.

## Folder Contract / Folder-এর দায়িত্ব

- `lib/00.Fundamentals`: Dart and Flutter fundamentals, entry point, widget structure, and app shells.
- `lib/01.MaterialApp`: Material widget and API lessons.
- `lib/02.CupertinoApp`: Cupertino widget and API lessons.
- `lib/03.AdaptiveApp`: platform detection and adaptive UI lessons.
- `lib/main.dart`: package-level runnable sample app entry point.
- `docs`: repository-wide architecture, setup, syllabus, and authoring rules.
- `backend`: backend API, database migrations, seeds, and tests.
- `firebase`: Firebase rules and safe configuration templates.
- `test`: automated tests.
- `assets`: shared non-code resources.

The numbered Dart files under the four learning modules are standalone
lesson examples. They are not intended to be imported together into one app.
The package itself is launched from `lib/main.dart`.

## Required Lesson Contract / প্রতিটি Lesson-এর নিয়ম

A substantial topic should include:

1. Concept and purpose / ধারণা ও উদ্দেশ্য
2. Correct widget, enum, helper, or controller category / সঠিক API category
3. Relevant constructor/API parameters and defaults / প্রাসঙ্গিক parameter ও default
4. A runnable, focused example / ছোট ও রানযোগ্য উদাহরণ
5. English and Bangla explanation / English ও Bangla ব্যাখ্যা
6. Common mistakes, constraints, and lifecycle notes / ভুল, constraints ও lifecycle
7. Practical tasks / অনুশীলনী

Do not invent parameters for an API. Document only the actual constructor or
members relevant to the lesson, and state when an item is an enum/helper rather
than a Widget.

## Naming Rules

- Numbered module and category folders use `NN.DescriptivePascalCase`.
- Prefer complete, descriptive folder names over abbreviations.
- Use `Helpers` for enums, values, controllers, and supporting APIs; use
  `Widgets` for actual widgets.
- Number lesson files sequentially within their category.
- Do not reuse a number within the same folder.
- Use one canonical lesson for each concept. Other lessons may demonstrate
  that concept in context, but should link/reference the canonical lesson
  instead of repeating the full explanation.
- Keep repository-wide Markdown documentation under `docs/`; keep runnable
  Flutter lesson source under `lib/`.

## Canonical Concept Locations

- `Spacer`: MaterialApp → Layout → Linear → Widgets.
- `Placeholder`: MaterialApp → Layout → Foundation → Widgets.
- `Directionality`: MaterialApp → Layout → Foundation → Helpers/Core.
- `TextDirection`: the enum and its Row/Flex usage belong in Linear Helpers.

## File Rules

- `.dart`: executable Dart/Flutter lesson or application source.
- `.md`: editable theory, syllabus, reference, architecture, and authoring docs.
- `.sql`: database schema, migration, and seed scripts.
- `.yaml` / `.yml`: package and tool configuration.
- `.example`: safe configuration templates without credentials.

Improve existing lessons incrementally. Do not remove unique teaching material
just to make the tree look uniform.
