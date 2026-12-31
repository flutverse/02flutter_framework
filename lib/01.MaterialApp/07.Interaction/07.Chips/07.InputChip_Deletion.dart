import 'package:material_ui/material_ui.dart';

void main() => runApp(const InputChipDeletionLessonApp());

class InputChipDeletionLessonApp extends StatelessWidget {
  const InputChipDeletionLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const InputChipDeletionPage(),
      );
}

class InputChipDeletionPage extends StatefulWidget {
  const InputChipDeletionPage({super.key});

  @override
  State<InputChipDeletionPage> createState() => _InputChipDeletionPageState();
}

class _InputChipDeletionPageState extends State<InputChipDeletionPage> {
  final List<String> _tags = ['Flutter', 'Dart', 'Firebase'];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('InputChip Deletion')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _tags.map((tag) {
              return InputChip(
                label: Text(tag),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$tag selected')),
                  );
                },
                onDeleted: () => setState(() => _tags.remove(tag)),
              );
            }).toList(),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => setState(() {
            _tags
              ..clear()
              ..addAll(['Flutter', 'Dart', 'Firebase']);
          }),
          tooltip: 'Restore tags',
          child: const Icon(Icons.restore),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
প্রতিটি InputChip-এর delete icon চাপলে parent List থেকে tag remove হয়। FAB
সব default tag restore করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. _tags parent data source।
2. map() প্রতিটি tag-এর জন্য InputChip তৈরি করে।
3. onDeleted selected tag list থেকে remove করে।
4. setState list update করে UI rebuild করে।
5. FAB original tag list restore করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INPUTCHIP DELETION
================================================================================
InputChip-এর onDeleted callback শুধু delete action জানায়; parent widget-কে
নিজের data source থেকে item remove করতে হয়। Stable unique key দরকার হলে
ListView.builder বা dynamic list-এ ValueKey ব্যবহার করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- onDeleted: VoidCallback?; delete callback।
- deleteIcon: Widget?; delete affordance।
- deleteIconColor: Color?; delete icon color।
- onPressed: VoidCallback?; chip action।
- onSelected: ValueChanged<bool>?; selection callback।
- label: Widget; chip content।
- selected: bool; selection state।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- InputChip: actionable/deletable chip।
- Chip: static tag।
- ActionChip: action-only chip।
- Wrap: responsive chip layout।
- ListView: scrollable chip collection।
- ValueKey: stable widget identity।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Undo SnackBar action যোগ করো।
- Delete confirmation dialog দেখাও।
- TextField থেকে নতুন tag add করো।
- Duplicate tag prevent করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- InputChip
- Chip
- ActionChip
- Wrap
- List<String>
- ScaffoldMessenger

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Delete icon দিয়ে tag remove করো।
2. Restore action যোগ করো।
3. Undo action দিয়ে deleted tag ফিরিয়ে আনো।
4. TextField থেকে নতুন tag add করো।
================================================================================
*/