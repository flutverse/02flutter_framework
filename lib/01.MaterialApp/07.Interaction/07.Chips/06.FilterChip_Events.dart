import 'package:material_ui/material_ui.dart';

void main() => runApp(const FilterChipEventsLessonApp());

class FilterChipEventsLessonApp extends StatelessWidget {
  const FilterChipEventsLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const FilterChipEventsPage(),
      );
}

class FilterChipEventsPage extends StatefulWidget {
  const FilterChipEventsPage({super.key});

  @override
  State<FilterChipEventsPage> createState() => _FilterChipEventsPageState();
}

class _FilterChipEventsPageState extends State<FilterChipEventsPage> {
  bool _selected = false;
  int _eventCount = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('FilterChip Events')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilterChip(
                label: const Text('Flutter'),
                selected: _selected,
                onSelected: (value) {
                  setState(() {
                    _selected = value;
                    _eventCount++;
                  });
                },
              ),
              const SizedBox(height: 12),
              Text('Selected: $_selected'),
              Text('Selection events: $_eventCount'),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
FilterChip নির্বাচন বা deselect করলে onSelected callback নতুন bool value দেয়।
প্রতিটি selection event count করা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. selected current selection state।
2. onSelected নতুন selected bool value দেয়।
3. setState UI ও event count update করে।
4. _eventCount প্রতিটি selection change count করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FILTERCHIP EVENTS
================================================================================
FilterChip event callback parent state update করার জন্য ব্যবহৃত হয়। Widget
নিজে selected value persist করে না; selected property parent থেকে control করতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- selected: bool; current selection।
- onSelected: ValueChanged<bool>?; selection change callback।
- onDeleted: VoidCallback?; delete action (Chip family-এর applicable widgets)।
- showCheckmark: bool; selection checkmark দেখায় কি না।
- selectedColor: Color?; selected background।
- checkmarkColor: Color?; checkmark color।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FilterChip: filter selection।
- ChoiceChip: single choice।
- InputChip: selection/action/delete combination।
- ValueChanged<bool>: selection callback typedef।
- Set<T>: multiple selected filters store করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- onSelected callback-এ filter list update করো।
- selectedColor পরিবর্তন করো।
- showCheckmark false করে compare করো।
- callback event count ও analytics log করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- FilterChip
- ChoiceChip
- InputChip
- ValueChanged<bool>
- Set<T>
- ChipThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Selection event count করো।
2. একাধিক FilterChip থেকে Set তৈরি করো।
3. Selected filters অনুযায়ী list filter করো।
================================================================================
*/