// File: 05.SegmentedBtn.dart
import 'package:material_ui/material_ui.dart';
enum ViewMode { list, grid, compact }
void main() => runApp(const SegmentedBtnApp());
class SegmentedBtnApp extends StatelessWidget {
  const SegmentedBtnApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SegmentedBtnPage());
}
class SegmentedBtnPage extends StatefulWidget {
  const SegmentedBtnPage({super.key});
  @override
  State<SegmentedBtnPage> createState() => _SegmentedBtnPageState();
}
class _SegmentedBtnPageState extends State<SegmentedBtnPage> {
  Set<ViewMode> _selected = {ViewMode.list};
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SegmentedButton')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      SegmentedButton<ViewMode>(
        segments: const [
          ButtonSegment(value: ViewMode.list, label: Text('List'),
            icon: Icon(Icons.view_list)),
          ButtonSegment(value: ViewMode.grid, label: Text('Grid'),
            icon: Icon(Icons.grid_view)),
          ButtonSegment(value: ViewMode.compact, label: Text('Compact'),
            icon: Icon(Icons.view_agenda_outlined)),
        ],
        selected: _selected,
        onSelectionChanged: (value) => setState(() => _selected = value),
        multiSelectionEnabled: false,
        showSelectedIcon: true,
      ),
      const SizedBox(height: 20),
      Text('Selected: ${_selected.first.name}'),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
SegmentedButton দিয়ে List, Grid ও Compact থেকে একটি view mode নির্বাচন করা
হয়েছে। নির্বাচিত value Set<ViewMode>-এ সংরক্ষিত থাকে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ButtonSegment প্রতিটি segment-এর value, label ও icon নির্ধারণ করে।
2. selected একটি Set, যা selected segment ধারণ করে।
3. onSelectionChanged নতুন selected Set দেয়।
4. multiSelectionEnabled false হলে একবারে একটি option select হয়।
5. showSelectedIcon selected segment-এ check icon দেখায়।
6. setState() নতুন selection UI-তে প্রতিফলিত করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SEGMENTEDBUTTON
================================================================================
SegmentedButton হলো Material 3 single বা multi-selection control। প্রতিটি
ButtonSegment option define করে। selected state Set<T> হিসেবে parent থেকে
দিতে হয়। multiSelectionEnabled true হলে একাধিক segment select করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
SegmentedButton<T>:
- segments: List<ButtonSegment<T>>; segment definitions।
- selected: Set<T>; selected values।
- onSelectionChanged: ValueChanged<Set<T>>?; selection callback।
- multiSelectionEnabled: bool; multiple selection allow করে।
- emptySelectionAllowed: bool; empty selection allow করে।
- showSelectedIcon: bool; selected icon show/hide।
- selectedIcon: Widget?; custom selected icon।
- style: ButtonStyle?; visual style।
- expandedInsets: EdgeInsetsGeometry?; expanded button inset।

ButtonSegment<T>:
- value: T; unique value।
- label: Widget?; text/content।
- icon: Widget?; leading icon।
- enabled: bool; segment enabled state।
- tooltip: String?; tooltip text।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ButtonSegment<T>: individual segment definition।
- SegmentedButtonThemeData: Material 3 segmented theme।
- Set<T>: selected value collection।
- ValueChanged<Set<T>>: selection callback।
- ToggleButtons: legacy segmented control alternative।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- multiSelectionEnabled true করে multi-select পরীক্ষা করুন।
- emptySelectionAllowed true করে deselection পরীক্ষা করুন।
- selectedIcon customize করুন।
- style দিয়ে segment padding ও shape পরিবর্তন করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- SegmentedButton
- ButtonSegment
- SegmentedButtonThemeData
- Set
- ToggleButtons
- ButtonStyle
- WidgetStateProperty

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Day/Week/Month calendar segment তৈরি করুন।
2. Multi-selection enable করুন।
3. selected values Text-এ দেখান।
4. একটি segment disabled করুন।
================================================================================
*/