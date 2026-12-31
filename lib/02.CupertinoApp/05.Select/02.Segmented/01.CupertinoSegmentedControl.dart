// File: 01.CupertinoSegmentedControl.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const SegmentedApp());
class SegmentedApp extends StatelessWidget {
  const SegmentedApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: SegmentedPage());
}
class SegmentedPage extends StatefulWidget {
  const SegmentedPage({super.key});
  @override
  State<SegmentedPage> createState() => _SegmentedPageState();
}
class _SegmentedPageState extends State<SegmentedPage> {
  String _period = 'Week';
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Segmented Control')),
    child: SafeArea(child: Center(child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CupertinoSegmentedControl<String>(
          children: const {'Day': Text('Day'), 'Week': Text('Week'), 'Month': Text('Month')},
          groupValue: _period,
          onValueChanged: (value) => setState(() => _period = value),
          selectedColor: CupertinoColors.systemTeal,
          unselectedColor: CupertinoColors.secondarySystemBackground,
          borderColor: CupertinoColors.systemTeal,
          pressedColor: CupertinoColors.systemTeal.withAlpha(45),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
        const SizedBox(height: 20),
        Text('Selected period: $_period'),
      ]),
    ))),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoSegmentedControl দিয়ে Day, Week ও Month থেকে একটি period নির্বাচন
করা হয়েছে। নির্বাচিত value state-এ সংরক্ষণ করা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. children হলো segment key ও তার widget-এর Map।
2. groupValue বর্তমান নির্বাচিত key।
3. onValueChanged নতুন key ফেরত দেয়।
4. setState নির্বাচিত key update করে।
5. selectedColor, unselectedColor ও borderColor visual state নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSEGMENTEDCONTROL
================================================================================
CupertinoSegmentedControl একাধিক mutually exclusive option-কে পাশাপাশি
segment হিসেবে দেখায়। প্রতিটি segment children Map-এর একটি entry। এটি
controlled widget; groupValue parent থেকে আসে এবং onValueChanged callback
নির্বাচনের পরিবর্তন জানায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- children: Map<T, Widget>; segment key ও তার widget-এর map, required।
- groupValue: T?; selected key।
- onValueChanged: ValueChanged<T>; selection callback।
- unselectedColor: Color?; unselected segment background।
- selectedColor: Color?; selected segment background।
- pressedColor: Color?; press feedback color।
- borderColor: Color?; segment border color।
- padding: EdgeInsetsGeometry?; segment content padding।
- disabledChildren: Set<T>; disabled segment key-গুলোর set।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoSlidingSegmentedControl: sliding thumb-সহ alternative।
- ValueChanged<T>: selected key callback type।
- Map<T, Widget>: segment definition।
- Set<T>: disabled key collection।
- setState(): selected value update করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- disabledChildren-এ একটি key দিয়ে disable করে দেখুন।
- selectedColor ও pressedColor আলাদা করে পরীক্ষা করুন।
- segment label-এর বদলে icon ও text ব্যবহার করুন।
- ছোট screen-এ segment-এর width পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSegmentedControl
- CupertinoSlidingSegmentedControl
- Map
- Set
- ValueChanged
- StatefulWidget
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Day/Week/Month-এর বদলে Small/Medium/Large দিন।
2. একটি segment disabled করুন।
3. selected value দিয়ে content পরিবর্তন করুন।
4. selected ও unselected color পরিবর্তন করুন।
================================================================================
*/