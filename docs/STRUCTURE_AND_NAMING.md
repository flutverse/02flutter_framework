# Repository Structure and Naming Audit

## Canonical module layout

```text
lib/
├── 00.Fundamentals/
├── 01.MaterialApp/
├── 02.CupertinoApp/
├── 03.AdaptiveApp/
└── main.dart
docs/
├── LEARNING_SYSTEM.md
├── STRUCTURE_AND_NAMING.md
└── learning/
    └── authoring/
        ├── SYLLABUS.md
        ├── FOLDER_STRUCTURE_TEMPLATE.md
        └── LESSON_AUTHORING_PROMPT.md
```

## Naming standard

1. Numbered folders use a two-digit prefix and descriptive PascalCase.
2. Prefer full names such as `MaterialApp`, `CupertinoApp`,
   `AdaptiveApp`, `Display`, and `Navigation`.
3. Use consistent casing: `Helpers`, `Core`, and `Widgets`.
4. Lesson files use unique, sequential numbering within each category.
5. Platform-generated folders and files are not renamed for lesson-style naming.

## Concept duplication resolved

| Concept | Canonical lesson |
|---|---|
| Spacer | `01.MaterialApp/02.Layout/02.Linear/Widgets/06.Spacer.dart` |
| Placeholder | `01.MaterialApp/02.Layout/01.Foundation/Widgets/03.Placeholder.dart` |
| Directionality widget | `01.MaterialApp/02.Layout/01.Foundation/Helpers/Core/22.Directionality.dart` |

The duplicate Spacer, Placeholder, and mislabeled TextDirection/Directionality
lesson files under Foundation Helpers were removed. The `TextDirection` enum
lesson in Linear Helpers remains: an enum is not the same API as the
`Directionality` widget. Contextual examples may still use these APIs, but
each concept has one canonical lesson.

## Documentation placement

Repository-wide syllabus, authoring prompts, and folder templates are under
`docs/learning/authoring/`. The `lib/` directory is reserved for runnable
Dart/Flutter lessons and the package entry point.

## Verification checklist

- [x] Duplicate Dart basenames removed from the learning tree.
- [x] Duplicate canonical lessons consolidated.
- [x] Numbered folder names standardized for module, display, navigation, and Core folders.
- [x] Authoring documentation moved out of `lib/`.
- [ ] Run `flutter analyze` and `flutter test` locally after pulling.
