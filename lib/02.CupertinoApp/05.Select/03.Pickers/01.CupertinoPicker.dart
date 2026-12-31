// File: 01.CupertinoPicker.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const PickerApp());
class PickerApp extends StatelessWidget {
  const PickerApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: PickerPage());
}
class PickerPage extends StatefulWidget {
  const PickerPage({super.key});
  @override
  State<PickerPage> createState() => _PickerPageState();
}
class _PickerPageState extends State<PickerPage> {
  static const _items = ['Red', 'Green', 'Blue', 'Gold'];
  int _selected = 0;
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Cupertino Picker')),
    child: SafeArea(child: Center(child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 180,
          width: 220,
          child: CupertinoPicker(
            itemExtent: 42,
            useMagnifier: true,
            magnification: 1.15,
            looping: false,
            onSelectedItemChanged: (index) => setState(() => _selected = index),
            children: _items.map((item) => Center(child: Text(item))).toList(),
          ),
        ),
        Text('Selected: ${_items[_selected]}'),
      ],
    ))),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoPicker দিয়ে spinning wheel selector তৈরি করা হয়েছে। ব্যবহারকারী
wheel scroll করলে selected index update হয় এবং নিচে নির্বাচিত item দেখা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. children picker-এর item widget list।
2. itemExtent প্রতিটি item-এর নির্দিষ্ট height।
3. onSelectedItemChanged নির্বাচিত item-এর index দেয়।
4. useMagnifier selected item-এ magnifier effect চালু করে।
5. looping false হলে শেষ item-এর পর wheel ঘুরে প্রথমে ফিরে আসে না।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOPICKER
================================================================================
CupertinoPicker হলো iOS-style wheel picker। এটি একবারে একটি item-কে selection
position-এ রাখে। children constructor-এ সব item-এর widget list দিতে হয়।
অনেক item বা dynamic data থাকলে CupertinoPicker.builder ব্যবহার করা উপযোগী।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- itemExtent: double; প্রতিটি item-এর height, required।
- onSelectedItemChanged: ValueChanged<int>; selected index callback।
- children: List<Widget>; picker item list, required।
- backgroundColor: Color?; picker background।
- offAxisFraction: double; wheel-এর horizontal offset।
- useMagnifier: bool; magnifier effect চালু করে।
- magnification: double; magnifier scale।
- squeeze: double; wheel item spacing density।
- diameterRatio: double; cylinder wheel diameter ratio।
- looping: bool; wheel circularভাবে repeat করবে কি না।
- selectionOverlay: Widget?; selected row-এর overlay।
- scrollController: FixedExtentScrollController?; scroll position control।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoPicker.builder: builder দিয়ে item তৈরি করে।
- FixedExtentScrollController: picker index ও scroll position নিয়ন্ত্রণ করে।
- ListWheelScrollView: wheel-style scrolling primitive।
- CupertinoPickerDefaultSelectionOverlay: default selected-row overlay।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- looping true করে wheel behavior দেখুন।
- magnification ও squeeze পরিবর্তন করুন।
- selectionOverlay customize করুন।
- FixedExtentScrollController দিয়ে initialItem নির্ধারণ করুন।
- item list বড় হলে builder constructor ব্যবহার করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPicker
- CupertinoPicker.builder
- FixedExtentScrollController
- ListWheelScrollView
- CupertinoPickerDefaultSelectionOverlay
- ListWheelChildListDelegate
- ValueChanged<int>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Month-এর 12টি item দিয়ে picker তৈরি করুন।
2. নির্বাচিত month Text-এ দেখান।
3. looping true করে পরীক্ষা করুন।
4. initialItem 2 সেট করুন।
================================================================================
*/