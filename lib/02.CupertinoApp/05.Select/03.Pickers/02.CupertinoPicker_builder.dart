// File: 02.CupertinoPicker_builder.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const BuilderPickerApp());
class BuilderPickerApp extends StatelessWidget {
  const BuilderPickerApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: BuilderPickerPage());
}
class BuilderPickerPage extends StatefulWidget {
  const BuilderPickerPage({super.key});
  @override
  State<BuilderPickerPage> createState() => _BuilderPickerPageState();
}
class _BuilderPickerPageState extends State<BuilderPickerPage> {
  int _selected = 0;
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Picker Builder')),
    child: SafeArea(child: Center(child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 190,
          width: 220,
          child: CupertinoPicker.builder(
            itemExtent: 44,
            childCount: 12,
            onSelectedItemChanged: (index) => setState(() => _selected = index),
            itemBuilder: (context, index) => Center(
              child: Text('Month ' + (index + 1).toString()),
            ),
            selectionOverlay: const CupertinoPickerDefaultSelectionOverlay(
              capStartEdge: false,
              capEndEdge: false,
            ),
          ),
        ),
        Text('Selected month: ' + (_selected + 1).toString()),
      ],
    ))),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoPicker.builder ব্যবহার করে 12টি month item lazily তৈরি করা হয়েছে।
Scroll করলে নির্বাচিত index ও month number update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. itemBuilder index অনুযায়ী item widget তৈরি করে।
2. childCount মোট item সংখ্যা নির্ধারণ করে।
3. itemExtent প্রতিটি item-এর height নির্ধারণ করে।
4. onSelectedItemChanged নির্বাচিত index জানায়।
5. selectionOverlay নির্বাচিত row-এর overlay customize করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOPICKER.BUILDER
================================================================================
CupertinoPicker.builder হলো CupertinoPicker-এর builder constructor। এটি
একটি List<Widget> আগেই তৈরি না করে প্রয়োজন অনুযায়ী itemBuilder callback দিয়ে
item তৈরি করে। বড় বা dynamic dataset-এর ক্ষেত্রে এটি memory ও build work
সাশ্রয় করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- itemExtent: double; item height, required।
- onSelectedItemChanged: ValueChanged<int>; selected index callback।
- itemBuilder: IndexedWidgetBuilder; index থেকে widget তৈরি করে।
- childCount: int?; item সংখ্যা; null হলে builder সীমাহীন item দিতে পারে।
- backgroundColor: Color?; picker background।
- selectionOverlay: Widget?; selected row overlay।
- scrollController: FixedExtentScrollController?; scroll position control।
- looping: bool; item sequence circularভাবে repeat করে কি না।
- useMagnifier: bool; magnifier effect।
- magnification: double; magnifier scale।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoPicker: fixed children list-এর constructor।
- IndexedWidgetBuilder: BuildContext ও index নিয়ে Widget ফেরত দেয়।
- FixedExtentScrollController: selected item position control।
- CupertinoPickerDefaultSelectionOverlay: default selection overlay।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- childCount null রেখে সীমাহীন index handling পরীক্ষা করুন।
- index range check করে data list থেকে item দেখান।
- scrollController দিয়ে initialItem সেট করুন।
- selectionOverlay বাদ দিয়ে default behavior দেখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPicker
- CupertinoPicker.builder
- IndexedWidgetBuilder
- FixedExtentScrollController
- CupertinoPickerDefaultSelectionOverlay
- ListWheelChildBuilderDelegate

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. 100টি numbered item তৈরি করুন।
2. itemBuilder-এ data list থেকে নাম দেখান।
3. initialItem 5 দিয়ে শুরু করুন।
4. selected index থেকে corresponding data দেখান।
================================================================================
*/