// File: 01.SelectionArea.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const SelectionAreaApp());
class SelectionAreaApp extends StatelessWidget {
  const SelectionAreaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SelectionAreaPage());
}
class SelectionAreaPage extends StatelessWidget {
  const SelectionAreaPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SelectionArea')),
    body: const Padding(
      padding: EdgeInsets.all(20),
      child: SelectionArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Select text across this area', style: TextStyle(fontSize: 22)),
          SizedBox(height: 12),
          Text('You can drag across multiple text widgets and select their content.'),
          SizedBox(height: 12),
          SelectableText('This SelectableText also participates in selection.'),
        ]),
      ),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
SelectionArea-এর ভিতরে একাধিক Text widget রাখা হয়েছে। Mouse বা touch দিয়ে
একাধিক text widget-এর content জুড়ে selection করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. SelectionArea child subtree-তে selectable region তৈরি করে।
2. একাধিক text widget একই selection interaction-এ অংশ নিতে পারে।
3. SelectableText নিজেও selectable content সরবরাহ করে।
4. SelectionArea-এর context menu platform অনুযায়ী default toolbar দেখায়।
5. Padding content-এর চারপাশে spacing দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SELECTIONAREA
================================================================================
SelectionArea একটি subtree-এর text-কে একত্রে selectable করে। এটি desktop-এ
mouse drag এবং supported touch platform-এ long-press/drag selection সমর্থন করে।
একাধিক text block-এর মধ্যে selection প্রয়োজন হলে এটি ব্যবহার করুন; একটি
single text-এর জন্য SelectableText যথেষ্ট হতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; selectable subtree, required।
- focusNode: FocusNode?; selection focus control।
- selectionControls: TextSelectionControls?; selection handles/toolbar controls।
- contextMenuBuilder: SelectableRegionContextMenuBuilder?; custom context menu।
- magnifierConfiguration: TextMagnifierConfiguration?; magnifier behavior।
- onSelectionChanged: SelectionChangedCallback?; selection update callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- SelectableText: single text selection widget।
- SelectionContainer: selection boundary/control।
- SelectableRegion: lower-level selectable region।
- SelectionListener: selection changes observe করে।
- SelectionChangedCause: selection change cause enum।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- contextMenuBuilder দিয়ে custom toolbar তৈরি করুন।
- SelectionContainer.disabled দিয়ে subtree selection বন্ধ করুন।
- selectionControls পরিবর্তন করে platform behavior পরীক্ষা করুন।
- Text, RichText ও SelectableText একসঙ্গে ব্যবহার করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- SelectionArea
- SelectableText
- SelectionContainer
- SelectableRegion
- SelectionListener
- TextSelectionControls
- TextMagnifierConfiguration

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একাধিক paragraph যোগ করে cross-widget selection পরীক্ষা করুন।
2. একটি child subtree selection থেকে বাদ দিন।
3. custom context menu তৈরি করুন।
4. selection change callback দিয়ে selected text length দেখান।
================================================================================
*/