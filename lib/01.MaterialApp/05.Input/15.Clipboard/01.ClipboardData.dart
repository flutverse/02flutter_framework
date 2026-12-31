// File: 01.ClipboardData.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const ClipboardPracticeApp());

class ClipboardPracticeApp extends StatelessWidget {
  const ClipboardPracticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: ClipboardPracticePage(),
      );
}

class ClipboardPracticePage extends StatefulWidget {
  const ClipboardPracticePage({super.key});

  @override
  State<ClipboardPracticePage> createState() => _ClipboardPracticePageState();
}

class _ClipboardPracticePageState extends State<ClipboardPracticePage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: 'Text to copy');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _copyText() async {
    await Clipboard.setData(ClipboardData(text: _controller.text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Text copied to clipboard')),
    );
  }

  Future<void> _pasteText() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    _controller.text = data?.text ?? '';
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Clipboard text loaded')),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Clipboard Practice')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Text',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: _copyText,
                    icon: const Icon(Icons.copy),
                    label: const Text('Copy'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _pasteText,
                    icon: const Icon(Icons.content_paste),
                    label: const Text('Paste'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
TextField-এর text Clipboard-এ copy এবং Clipboard থেকে paste করা হয়েছে।
TextEditingController initState-এ তৈরি ও dispose-এ release করা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Clipboard.setData() system clipboard-এ data লেখে।
2. ClipboardData(text: ...) clipboard payload তৈরি করে।
3. Clipboard.getData(Clipboard.kTextPlain) plain text পড়ে।
4. getData() ClipboardData? ফেরত দেয়; তাই null check প্রয়োজন।
5. TextEditingController pasted text field-এ বসায়।
6. Clipboard operation asynchronous; তাই Future ব্যবহার করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CLIPBOARDDATA
================================================================================
ClipboardData হলো clipboard-এ রাখা content-এর data object; এটি Widget নয়।
Flutter services library-এর Clipboard class system clipboard read/write করে।
ClipboardData-এর text property plain text ধারণ করে। Platform ও browser policy
অনুযায়ী clipboard access-এর জন্য user interaction বা permission requirement
থাকতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
ClipboardData:
- ClipboardData({String? text}): clipboard payload তৈরি করে।
- text: String?; clipboard-এর plain text content।

Clipboard:
- Clipboard.setData(ClipboardData data): clipboard-এ data লেখে।
- Clipboard.getData(String format): requested format-এর data পড়ে।
- Clipboard.kTextPlain: plain text format identifier।
- Clipboard.hasStrings(): clipboard-এ string data আছে কি না জানায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TextEditingController: TextField-এর text নিয়ন্ত্রণ করে।
- Clipboard: system clipboard service।
- ClipboardData: clipboard payload।
- Clipboard.kTextPlain: plain text format।
- SnackBar: operation result user-কে জানায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- ClipboardData থেকে read করা text null হলে empty state দেখান।
- Copy করার আগে text trim করে দেখুন।
- URL বা multi-line text copy/paste করুন।
- Clipboard access failure হলে try/catch যোগ করুন।
- Sensitive data অপ্রয়োজনে clipboard-এ রাখবেন না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================
- Clipboard
- ClipboardData
- TextEditingController
- TextField
- Clipboard.kTextPlain
- Future
- SnackBar

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Copy button দিয়ে user-entered text copy করুন।
2. Paste button দিয়ে clipboard text load করুন।
3. Empty clipboard-এর জন্য message দেখান।
4. Copy/paste operation-এর error handle করুন।
================================================================================
*/