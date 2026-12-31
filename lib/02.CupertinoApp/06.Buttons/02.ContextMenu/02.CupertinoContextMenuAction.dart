// File: 02.CupertinoContextMenuAction.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const ContextActionApp());
class ContextActionApp extends StatelessWidget {
  const ContextActionApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: const CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: ContextActionPage());
}
class ContextActionPage extends StatefulWidget {
  const ContextActionPage({super.key});
  @override
  State<ContextActionPage> createState() => _ContextActionPageState();
}
class _ContextActionPageState extends State<ContextActionPage> {
  String _message = 'Choose an action';
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(
      middle: Text('Context Menu Action')),
    child: SafeArea(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      CupertinoContextMenuAction(
        isDefaultAction: true,
        trailingIcon: CupertinoIcons.share,
        onPressed: () => setState(() => _message = 'Share selected'),
        child: const Text('Share'),
      ),
      CupertinoContextMenuAction(
        isDestructiveAction: true,
        trailingIcon: CupertinoIcons.delete,
        onPressed: () => setState(() => _message = 'Delete selected'),
        child: const Text('Delete'),
      ),
      const SizedBox(height: 16),
      Text(_message),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoContextMenuAction দিয়ে Share ও Delete action row দেখানো হয়েছে।
Action চাপলে নিচে selection message update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. child action-এর label/content।
2. onPressed action select হলে callback চালায়।
3. isDefaultAction default/emphasized action style নির্দেশ করে।
4. isDestructiveAction destructive action-এর style নির্দেশ করে।
5. trailingIcon row-এর trailing side-এ icon দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOCONTEXTMENUACTION
================================================================================
CupertinoContextMenuAction হলো CupertinoContextMenu-এর action row widget।
এটি label, optional icon এবং action callback একত্রে উপস্থাপন করে। সাধারণত
CupertinoContextMenu-এর actions list-এর মধ্যে ব্যবহার করা হয়; standalone
preview এখানে API শেখানোর জন্য দেখানো হয়েছে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; action content।
- onPressed: VoidCallback?; action callback।
- isDefaultAction: bool; default action appearance।
- isDestructiveAction: bool; destructive appearance।
- trailingIcon: IconData?; trailing icon।
- trailingIcon: IconData?; action-এর trailing icon।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoContextMenu: context menu container।
- CupertinoButton: general Cupertino action button।
- VoidCallback: no-argument callback type।
- CupertinoIcons: iOS-style icon collection।
- setState(): page state update করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- leading/trailing icon option তুলনা করুন।
- isDestructiveAction true করে destructive appearance দেখুন।
- onPressed-এ share বা delete confirmation flow যুক্ত করুন।
- action list-এর মধ্যে divider ও spacing পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoContextMenuAction
- CupertinoContextMenu
- CupertinoButton
- CupertinoIcons
- VoidCallback
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Rename action যোগ করুন।
2. Delete action-কে destructive রাখুন।
3. trailing icon পরিবর্তন করুন।
4. action callback-এ confirmation dialog দেখান।
================================================================================
*/