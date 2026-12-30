# Lesson Folder Structure Template

> **Status:** This is an authoring reference, not an authoritative snapshot of
> the repository. The live Git tree is the source of truth. Check the current
> module folders and [SYLLABUS.md](SYLLABUS.md) before generating or renaming
> lesson files.

## Current module roots

```text
lib/
├── 00.Fundamentals/
├── 01.MaterialApp/
├── 02.CupertinoApp/
├── 03.AdaptiveApp/
└── main.dart
```

## Naming convention

- Module/category folders: `NN.DescriptivePascalCase`
- Lesson files: `NN.Topic_Name.dart`
- Use `Helpers` for enums, values, controllers, and supporting APIs.
- Use `Widgets` for actual Flutter widgets.
- Keep numbering sequential and unique among siblings.
- Prefer descriptive full names over abbreviations.

Do not generate a new tree from an old copied syllabus. Use the current GitHub
folder structure and update this document whenever the canonical module
structure changes.
