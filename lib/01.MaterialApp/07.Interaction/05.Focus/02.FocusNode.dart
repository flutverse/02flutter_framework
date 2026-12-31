import 'package:material_ui/material_ui.dart';

void main() => runApp(const FocusNodeLessonApp());

class FocusNodeLessonApp extends StatelessWidget {
  const FocusNodeLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: FocusNodeLessonPage(),
      );
}

class FocusNodeLessonPage extends StatefulWidget {
  const FocusNodeLessonPage({super.key});

  @override
  State<FocusNodeLessonPage> createState() => _FocusNodeLessonPageState();
}

class _FocusNodeLessonPageState extends State<FocusNodeLessonPage> {
  final FocusNode _focusNode = FocusNode(debugLabel: 'Example field');
  String _status = 'Not focused';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() => _status = _focusNode.hasFocus ? 'Focused' : 'Not focused');
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FocusNode')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              focusNode: _focusNode,
              decoration: const InputDecoration(labelText: 'Focus this field'),
            ),
            const SizedBox(height: 16),
            Text(_status),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  onPressed: _focusNode.requestFocus,
                  child: const Text('Request focus'),
                ),
                OutlinedButton(
                  onPressed: _focusNode.unfocus,
                  child: const Text('Unfocus'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
FocusNode controller TextField-এর focus state manage করে। Listener add/remove
এবং dispose lifecycle দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. FocusNode একটি focus tree node controller।
2. TextField-এর focusNode parameter-এ attach করা হয়েছে।
3. requestFocus() focus নেয়; unfocus() focus ছাড়ে।
4. hasFocus current focus status দেয়।
5. addListener/removeListener change observe করে।
6. dispose() node-এর resources release করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FOCUSNODE
================================================================================
FocusNode Widget নয়; এটি ChangeNotifier-ভিত্তিক focus controller। State object-এ
একবার তৈরি করো, build-এ নতুন করে নয়। যে State FocusNode তৈরি করে, সেই State-ই
dispose করবে। একই FocusNode একাধিক widget-এ অনিচ্ছাকৃতভাবে share করবে না।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
FocusNode({String? debugLabel, bool skipTraversal = false,
  bool canRequestFocus = true})

- hasFocus / hasPrimaryFocus: focus status।
- context: attached BuildContext?।
- requestFocus([FocusNode? node]): focus request।
- unfocus({UnfocusDisposition disposition = UnfocusDisposition.scope}): focus ছাড়ে।
- addListener(VoidCallback listener) / removeListener(...): change listener।
- dispose(): resource release।
- attach(BuildContext context, {FocusOnKeyEventCallback? onKeyEvent}): attach to tree।
- reparent({FocusNode? parent}): focus tree parent update।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Focus: FocusNode-কে widget tree-তে attach করে।
- FocusScopeNode: focus scope controller।
- FocusManager: primary focus manage করে।
- FocusAttachment: node attachment lifecycle।
- TextField: editable text input।
- FocusTraversalPolicy: focus traversal order।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- debugLabel দিয়ে DevTools/debugging সহজ করো।
- hasPrimaryFocus ও hasFocus-এর পার্থক্য পরীক্ষা করো।
- UnfocusDisposition.scope ও previouslyFocusedChild তুলনা করো।
- Controller dispose করতে ভুলবে না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- FocusNode
- Focus
- FocusScopeNode
- FocusManager
- FocusAttachment
- FocusTraversalPolicy
- TextField

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Button press-এ TextField focus করো।
2. Unfocus button তৈরি করো।
3. Focus status Text-এ দেখাও।
4. দুটি TextField-এর মধ্যে focus move করো।
================================================================================
*/