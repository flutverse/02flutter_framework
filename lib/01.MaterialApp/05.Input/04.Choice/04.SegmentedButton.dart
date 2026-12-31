import 'package:material_ui/material_ui.dart';

enum CalendarView { day, week, month }

void main() => runApp(const SegmentedButtonPracticeApp());

class SegmentedButtonPracticeApp extends StatelessWidget {
  const SegmentedButtonPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: SegmentedButtonPracticePage(),
    );
  }
}

class SegmentedButtonPracticePage extends StatefulWidget {
  const SegmentedButtonPracticePage({super.key});

  @override
  State<SegmentedButtonPracticePage> createState() =>
      _SegmentedButtonPracticePageState();
}

class _SegmentedButtonPracticePageState
    extends State<SegmentedButtonPracticePage> {
  Set<CalendarView> _selected = {CalendarView.day};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SegmentedButton Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SegmentedButton<CalendarView>(
              segments: const [
                ButtonSegment(
                  value: CalendarView.day,
                  label: Text('Day'),
                  icon: Icon(Icons.view_day),
                ),
                ButtonSegment(
                  value: CalendarView.week,
                  label: Text('Week'),
                  icon: Icon(Icons.view_week),
                ),
                ButtonSegment(
                  value: CalendarView.month,
                  label: Text('Month'),
                  icon: Icon(Icons.calendar_month),
                ),
              ],
              selected: _selected,
              onSelectionChanged: (selection) {
                setState(() => _selected = selection);
              },
              showSelectedIcon: false,
            ),
            const SizedBox(height: 20),
            Text('Selected: ${_selected.first.name}'),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CalendarView enum segment values type-safe করে।
2. ButtonSegment প্রতিটি option-এর value/label/icon describe করে।
3. selected হলো বর্তমানে selected values-এর Set।
4. onSelectionChanged নতুন selected Set দেয়।
5. Parent setState() দিয়ে selected Set update করে।
6. multiSelectionEnabled default false; তাই একবারে একটি segment selected।
7. showSelectedIcon false করলে selected check icon hide হয়।
8. SegmentedButton নিজে selection value store করে না; parent controlled state রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SEGMENTEDBUTTON<T>
================================================================================

📌 SegmentedButton কী?
   - Material 3 button group; সীমিত কয়েকটি option-এর মধ্যে selection নেয়।
   - View switch, filter mode বা sort mode-এর জন্য উপযুক্ত।
   - এটি StatefulWidget হলেও selected value parent controlled।
   - প্রতিটি option ButtonSegment<T> দিয়ে define হয়।

📌 Important behavior:
   1. segments-এ অন্তত একটি ButtonSegment থাকতে হবে।
   2. সাধারণত 2–5টি segment recommended।
   3. selected required Set<T>।
   4. Default multiSelectionEnabled false; একটি segment select হবে।
   5. multiSelectionEnabled true হলে একাধিক segment select করা যায়।
   6. emptySelectionAllowed true হলে selected Set empty হতে পারে।
   7. onSelectionChanged null হলে পুরো SegmentedButton disabled।
   8. ButtonSegment.enabled false হলে individual segment disabled।
   9. showSelectedIcon default true।
   10. পাঁচটির বেশি option হলে FilterChip/ChoiceChip consider করো।

📌 শেখার লক্ষ্য:
   - ButtonSegment ও selected Set বোঝা।
   - Single/multiple selection configure করা।
   - Empty selection behavior বোঝা।
   - ButtonStyle ও theme ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SEGMENTEDBUTTON<T>
================================================================================

📌 Constructor:

SegmentedButton<T>({
  Key? key,
  required List<ButtonSegment<T>> segments,
  required Set<T> selected,
  ValueChanged<Set<T>>? onSelectionChanged,
  bool multiSelectionEnabled = false,
  bool emptySelectionAllowed = false,
  EdgeInsets? expandedInsets,
  ButtonStyle? style,
  bool showSelectedIcon = true,
  Widget? selectedIcon,
  Axis direction = Axis.horizontal,
})

1. segments → List<ButtonSegment<T>>
   - Required।
   - Button options descriptions।

2. selected → Set<T>
   - Required।
   - Currently selected segment values।

3. onSelectionChanged → ValueChanged<Set<T>>?
   - Selection change হলে new Set দেয়।
   - null হলে পুরো widget disabled।

4. multiSelectionEnabled → bool
   - Default false।
   - একাধিক segment select করা যাবে কি না।

5. emptySelectionAllowed → bool
   - Default false।
   - সব segment deselect করে empty Set রাখা যাবে কি না।

6. expandedInsets → EdgeInsets?
   - Default null।
   - Parent available space অনুযায়ী button expand করে এবং padding নির্ধারণ করে।

7. style → ButtonStyle?
   - Button ও segment appearance customize করে।

8. showSelectedIcon → bool
   - Default true।
   - Selected segment-এ selectedIcon দেখাবে কি না।

9. selectedIcon → Widget?
   - Default check icon override করে।

10. direction → Axis
    - Default Axis.horizontal।
    - Horizontal/vertical segment arrangement।

📌 Constructor assertions:
   - segments.length অবশ্যই 0-এর বেশি।
   - selected empty হলে emptySelectionAllowed true হতে হবে।
   - selected-এ একাধিক value হলে multiSelectionEnabled true হতে হবে।

================================================================================
🇧🇩 4.1 BUTTONSEGMENT<T> – SEGMENT CONFIGURATION
================================================================================

📌 Constructor:

ButtonSegment<T>({
  required T value,
  Widget? icon,
  Widget? label,
  String? tooltip,
  bool enabled = true,
})

1. value → T
   - Required; unique segment value।

2. icon → Widget?
   - Optional leading icon।

3. label → Widget?
   - Optional segment label।

4. tooltip → String?
   - Segment tooltip।

5. enabled → bool
   - Default true; individual segment enable/disable।

📌 একটি ButtonSegment-এ icon, label বা দুটোই দেওয়া যায়।
📌 value unique রাখা উচিত।

================================================================================
🇧🇩 4.2 SEGMENTEDBUTTON – IMPORTANT PROPERTIES
================================================================================

1. segments → List<ButtonSegment<T>>
2. selected → Set<T>
3. onSelectionChanged → ValueChanged<Set<T>>?
4. multiSelectionEnabled → bool
5. emptySelectionAllowed → bool
6. expandedInsets → EdgeInsets?
7. style → ButtonStyle?
8. showSelectedIcon → bool
9. selectedIcon → Widget?
10. direction → Axis

================================================================================
🇧🇩 4.3 SEGMENTEDBUTTON – IMPORTANT METHODS
================================================================================

📌 SegmentedButton-এর নিজস্ব public methods নেই।
📌 Selection update parent State/setState() অথবা app state management দিয়ে করতে হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ButtonSegment<T>
   - Individual segment configuration।

2. ButtonStyle
   - SegmentedButton appearance।

3. SegmentedButtonTheme
   - Local inherited segmented-button theme।

4. SegmentedButtonThemeData
   - SegmentedButton default style configuration।

5. ThemeData
   - segmentedButtonTheme property রাখে।

6. Radio
   - Mutually exclusive selection alternative।

7. Checkbox
   - Boolean selection control।

8. FilterChip
   - Multiple filter selection; অনেক options-এর জন্য উপযোগী।

9. ChoiceChip
   - Single choice selection।

10. ToggleButtons
    - Material 2-era related widget; SegmentedButton সাধারণত preferred।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Multi-selection

SegmentedButton<String>(
  segments: const [
    ButtonSegment(value: 'lab', label: Text('Lab')),
    ButtonSegment(value: 'radiology', label: Text('Radiology')),
    ButtonSegment(value: 'dental', label: Text('Dental')),
  ],
  selected: selectedDepartments,
  multiSelectionEnabled: true,
  onSelectionChanged: (values) {
    setState(() => selectedDepartments = values);
  },
);

📌 B. Allow empty selection

SegmentedButton<String>(
  segments: const [
    ButtonSegment(value: 'day', label: Text('Day')),
    ButtonSegment(value: 'week', label: Text('Week')),
  ],
  selected: selected,
  emptySelectionAllowed: true,
  onSelectionChanged: (values) {
    setState(() => selected = values);
  },
);

📌 C. Vertical layout

SegmentedButton<String>(
  direction: Axis.vertical,
  segments: const [
    ButtonSegment(value: 'a', label: Text('Option A')),
    ButtonSegment(value: 'b', label: Text('Option B')),
  ],
  selected: selected,
  onSelectionChanged: (values) => setState(() => selected = values),
);

📌 D. Custom selected icon

SegmentedButton<String>(
  selectedIcon: const Icon(Icons.done_all),
  segments: segments,
  selected: selected,
  onSelectionChanged: onSelectionChanged,
);

📌 E. Disable one segment

ButtonSegment(
  value: 'locked',
  label: const Text('Locked'),
  enabled: false,
);

📌 F. Expanded width
   - expandedInsets দিয়ে parent width fill করাও।
   - SizedBox/constraints দিয়ে available space control করো।

📌 G. Multi-selection state
   - selected Set immutable copy করে update করো।
   - Example: setState(() => selected = values)。

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SegmentedButton<T>
- ButtonSegment<T>
- ButtonStyle
- SegmentedButtonTheme
- SegmentedButtonThemeData
- ThemeData
- Radio
- Checkbox
- FilterChip
- ChoiceChip
- ToggleButtons
- Axis

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and switch Day/Week/Month.
2. Add a fourth segment.
3. Use enum values for segments.
4. Enable multiSelectionEnabled.
5. Allow empty selection.
6. Change direction to Axis.vertical.
7. Add tooltips and icons.
8. Disable one segment.
9. Customize style and selectedIcon.
10. Explain the difference between SegmentedButton and Radio/FilterChip.

================================================================================
*/
