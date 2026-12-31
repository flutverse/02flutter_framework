// File: 03.TextSelectionToolbar.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const SelectionToolbarApp());
class SelectionToolbarApp extends StatelessWidget {
  const SelectionToolbarApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SelectionToolbarPage());
}
class SelectionToolbarPage extends StatelessWidget {
  const SelectionToolbarPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Selection Toolbar')),
    body: const Padding(
      padding: EdgeInsets.all(20),
      child: SelectableText(
        'Select this text to open the platform-adaptive selection toolbar.',
        style: TextStyle(fontSize: 20),
        contextMenuBuilder: _buildToolbar,
      ),
    ),
  );
  static Widget _buildToolbar(
    BuildContext context,
    EditableTextState editableTextState,
  ) {
    return AdaptiveTextSelectionToolbar.buttonItems(
      anchors: editableTextState.contextMenuAnchors,
      buttonItems: editableTextState.contextMenuButtonItems,
    );
  }
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
SelectableText-এর contextMenuBuilder দিয়ে AdaptiveTextSelectionToolbar তৈরি
করা হয়েছে। Selection করলে platform অনুযায়ী toolbar actions দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. contextMenuBuilder selection context পেলে custom toolbar widget তৈরি করে।
2. EditableTextState selection ও editing context সরবরাহ করে।
3. contextMenuAnchors toolbar-এর placement coordinates দেয়।
4. contextMenuButtonItems default copy/select/share ইত্যাদি action list দেয়।
5. AdaptiveTextSelectionToolbar platform অনুযায়ী toolbar layout বেছে নেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – TEXT SELECTION TOOLBAR
================================================================================
Text selection toolbar হলো selected text-এর জন্য contextual actions-এর UI।
SelectableText ও SelectionArea-তে contextMenuBuilder দিয়ে এটি customize করা যায়।
AdaptiveTextSelectionToolbar platform অনুযায়ী Material/Cupertino style toolbar
নির্বাচন করতে পারে। Default button items reuse করলে standard actions বজায় থাকে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
AdaptiveTextSelectionToolbar:
- AdaptiveTextSelectionToolbar.buttonItems({required anchors, required buttonItems}):
  button item list থেকে platform-adaptive toolbar তৈরি করে।
- anchors: TextSelectionToolbarAnchors; toolbar placement।
- buttonItems: List<ContextMenuButtonItem>; toolbar actions।
- child: Widget?; custom toolbar content, applicable constructor-এ।

SelectableText.contextMenuBuilder:
- BuildContext context; current context।
- EditableTextState editableTextState; selection/editor state।
- return Widget; custom context menu।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TextSelectionToolbar: Material text-selection toolbar surface।
- AdaptiveTextSelectionToolbar: platform-adaptive toolbar।
- ContextMenuButtonItem: toolbar action descriptor।
- EditableTextState: selection/editing state।
- SelectionArea: multi-widget text selection।
- SelectableText: selectable text widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- contextMenuButtonItems থেকে একটি action বাদ দিন।
- custom ContextMenuButtonItem যোগ করুন।
- anchors পরিবর্তন না করে toolbar position পরীক্ষা করুন।
- SelectionArea-এর contextMenuBuilder-এর সঙ্গে তুলনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- AdaptiveTextSelectionToolbar
- TextSelectionToolbar
- ContextMenuButtonItem
- EditableTextState
- SelectableText
- SelectionArea
- TextSelectionToolbarAnchors

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Copy action-এর label customize করুন।
2. একটি custom action যোগ করুন।
3. toolbar থেকে একটি default action বাদ দিন।
4. platform অনুযায়ী toolbar appearance পরীক্ষা করুন।
================================================================================
*/