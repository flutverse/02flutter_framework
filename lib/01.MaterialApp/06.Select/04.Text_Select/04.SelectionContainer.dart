// File: 04.SelectionContainer.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const SelectionContainerApp());
class SelectionContainerApp extends StatelessWidget {
  const SelectionContainerApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SelectionContainerPage());
}
class SelectionContainerPage extends StatelessWidget {
  const SelectionContainerPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SelectionContainer')),
    body: const Padding(
      padding: EdgeInsets.all(20),
      child: SelectionArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('This text can be selected.', style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          SelectionContainer.disabled(
            child: Text(
              'Selection is disabled for this subtree.',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
          ),
          SizedBox(height: 20),
          Text('Selection works again after the disabled container.'),
        ]),
      ),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
SelectionArea-এর মধ্যে SelectionContainer.disabled ব্যবহার করে একটি subtree-তে
text selection বন্ধ করা হয়েছে; অন্য text selectable থাকে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. SelectionArea parent subtree-তে selection enable করে।
2. SelectionContainer.disabled child subtree-র selection participation বন্ধ করে।
3. Disabled container-এর আগে ও পরে থাকা text selectable থাকে।
4. SelectionContainer selection boundary ও participation control করে।
5. এটি text rendering বা layout পরিবর্তন করে না; selection behavior নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SELECTIONCONTAINER
================================================================================
SelectionContainer selectable content-এর selection participation ও boundary
নিয়ন্ত্রণ করে। SelectionContainer.disabled একটি subtree-কে selection system
থেকে বাদ দেয়। এটি সাধারণত SelectionArea বা SelectableRegion-এর ভিতরে ব্যবহার
করা হয়, যখন কিছু text selectable এবং কিছু text non-selectable রাখা প্রয়োজন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- SelectionContainer({Key? key, SelectionRegistrar? registrar, required SelectionContainerDelegate delegate, required Widget child}): custom selection container তৈরি করে।
- SelectionContainer.disabled({Key? key, required Widget child}): subtree selection disable করে।
- registrar: SelectionRegistrar?; parent selection registrar; null হলে context থেকে resolve হয়।
- delegate: SelectionContainerDelegate; child Selectables-এর selection events handle করে।
- child: Widget; required child subtree।
- SelectionContainer.maybeOf(BuildContext context) → SelectionRegistrar?: nearest selection registrar দেয়; না থাকলে null।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- SelectionArea: selectable region তৈরি করে।
- SelectableRegion: lower-level selection region।
- SelectionRegistrar: selectable clients register করে।
- SelectionContainerDelegate: selection events-এর routing/handling customize করে।
- StaticSelectionContainerDelegate: static selectable children-এর default delegate implementation।
- SelectionListener: selection change observe করে।
- SelectableText: single selectable text widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- একাধিক disabled subtree তৈরি করুন।
- SelectionContainer groupId দিয়ে grouping পরীক্ষা করুন।
- SelectionArea বাদ দিলে behavior তুলনা করুন।
- selectable ও non-selectable content একই paragraph-এ সাজান।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- SelectionContainer
- SelectionContainerDelegate
- StaticSelectionContainerDelegate
- SelectionRegistrar
- SelectionArea
- SelectableRegion
- SelectionRegistrar
- SelectionListener
- SelectableText
- LocalKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. একটি icon label selection থেকে বাদ দিন।
2. একটি code block non-selectable করুন।
3. groupId দিয়ে selection grouping পরীক্ষা করুন।
4. SelectionContainer ও SelectionArea-এর দায়িত্ব আলাদা করে ব্যাখ্যা করুন।
================================================================================
*/