// File: 02.SelectableText.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const SelectableTextApp());
class SelectableTextApp extends StatelessWidget {
  const SelectableTextApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SelectableTextPage());
}
class SelectableTextPage extends StatefulWidget {
  const SelectableTextPage({super.key});
  @override
  State<SelectableTextPage> createState() => _SelectableTextPageState();
}
class _SelectableTextPageState extends State<SelectableTextPage> {
  TextSelection? _selection;
  static const _text = 'Long-press or drag across this text to select a portion.';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('SelectableText')),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        SelectableText(
          _text,
          style: const TextStyle(fontSize: 20, color: Colors.teal),
          showCursor: true,
          cursorColor: Colors.teal,
          selectionColor: Colors.tealAccent,
          onSelectionChanged: (selection, cause) =>
              setState(() => _selection = selection),
        ),
        const SizedBox(height: 16),
        Text(_selection == null
          ? 'Select some text'
          : 'Selected range: ${_selection!.start} – ${_selection!.end}'),
      ]),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
SelectableText দিয়ে একটি text paragraph নির্বাচনযোগ্য করা হয়েছে। Selection
পরিবর্তিত হলে start ও end offset দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. data হলো প্রদর্শিত text।
2. style text appearance নির্ধারণ করে।
3. showCursor cursor display control করে।
4. cursorColor ও selectionColor cursor/selection highlight color।
5. onSelectionChanged নতুন TextSelection ও SelectionChangedCause দেয়।
6. TextSelection.start/end selected range-এর character offsets।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SELECTABLETEXT
================================================================================
SelectableText হলো একটি text widget যার content user select ও copy করতে পারে।
এটি selection toolbar, cursor ও selection handles-এর behavior সমর্থন করে।
একটি text block selectable করতে এটি ব্যবহার করুন; একাধিক widget-এর text
একসঙ্গে select করতে SelectionArea ব্যবহার করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- data: String; displayed text।
- style: TextStyle?; text style।
- textAlign: TextAlign?; alignment।
- textDirection: TextDirection?; text direction।
- showCursor: bool; cursor visibility।
- autofocus: bool; initial focus।
- cursorColor: Color?; cursor color।
- selectionColor: Color?; selection highlight color।
- minLines/maxLines: int?; line bounds।
- onSelectionChanged: SelectionChangedCallback?; selection callback।
- contextMenuBuilder: EditableTextContextMenuBuilder?; custom toolbar।
- selectionControls: TextSelectionControls?; handles/toolbar controls।
- scrollPhysics: ScrollPhysics?; internal scroll physics।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TextSelection: selected text range।
- SelectionChangedCause: selection change source।
- SelectionArea: multiple widgets selection।
- AdaptiveTextSelectionToolbar: platform-adaptive selection toolbar।
- TextSelectionControls: selection handles and toolbar controls।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- contextMenuBuilder দিয়ে custom Copy/Share action যোগ করুন।
- maxLines ও minLines পরিবর্তন করুন।
- showCursor false করে পরীক্ষা করুন।
- selection callback-এ selected substring বের করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- SelectableText
- TextSelection
- SelectionChangedCause
- SelectionArea
- AdaptiveTextSelectionToolbar
- TextSelectionControls
- EditableText

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. বাংলা paragraph নির্বাচনযোগ্য করুন।
2. selected substring display করুন।
3. custom context menu তৈরি করুন।
4. cursor ও selection colors পরিবর্তন করুন।
================================================================================
*/