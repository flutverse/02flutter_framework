// File: 01.CupertinoContextMenu.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const ContextMenuApp());
class ContextMenuApp extends StatelessWidget {
  const ContextMenuApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: ContextMenuPage());
}
class ContextMenuPage extends StatelessWidget {
  const ContextMenuPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Context Menu')),
    child: SafeArea(child: Center(
      child: CupertinoContextMenu(
        enableHapticFeedback: true,
        actions: [
          CupertinoContextMenuAction(
            trailingIcon: CupertinoIcons.share,
            child: const Text('Share'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoContextMenuAction(
            isDestructiveAction: true,
            trailingIcon: CupertinoIcons.delete,
            child: const Text('Delete'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
        child: Container(
          width: 200,
          height: 130,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: CupertinoColors.systemTeal,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Text('Touch and hold',
            style: TextStyle(color: CupertinoColors.white)),
        ),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoContextMenu ব্যবহার করে touch-and-hold context menu তৈরি করা হয়েছে।
Menu-তে Share ও Delete action রয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. child হলো long-press করলে preview হওয়া widget।
2. actions হলো context menu-তে দেখানো action widget list।
3. enableHapticFeedback haptic feedback চালু করে।
4. CupertinoContextMenuAction প্রতিটি menu action তৈরি করে।
5. destructive action-কে isDestructiveAction true দিয়ে চিহ্নিত করা হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOCONTEXTMENU
================================================================================
CupertinoContextMenu হলো iOS-style touch-and-hold context menu। ব্যবহারকারী
child-এর উপর দীর্ঘক্ষণ press করলে preview এবং action list দেখায়। এটি সাধারণত
image, card বা list item-এর contextual action-এর জন্য ব্যবহৃত হয়। Menu action
শেষে route overlay বন্ধ করার আচরণ app-এর navigation context অনুযায়ী লিখতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- child: Widget; long-press preview content।
- actions: List<Widget>; context menu action list।
- enableHapticFeedback: bool; haptic feedback enable করে।
- previewBuilder: PreviewBuilder?; preview content customize করে।
- builder: CupertinoContextMenuBuilder?; builder constructor-এ menu child
  ও animation দিয়ে content তৈরি করে।
- CupertinoContextMenu.builder: builder-based constructor।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoContextMenuAction: menu action row।
- CupertinoButton: সাধারণ Cupertino action button।
- Navigator.pop(): overlay/route বন্ধ করে।
- PreviewBuilder: preview widget তৈরির callback type।
- Animation<double>: menu animation value।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- child হিসেবে image বা profile card ব্যবহার করুন।
- previewBuilder দিয়ে preview layout customize করুন।
- enableHapticFeedback false করে তুলনা করুন।
- share action-এ বাস্তব share workflow যুক্ত করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoContextMenu
- CupertinoContextMenuAction
- CupertinoButton
- Navigator
- Animation
- PreviewBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Context menu-তে তিনটি action যোগ করুন।
2. একটি action destructive করুন।
3. child-কে image card-এ পরিবর্তন করুন।
4. menu open ও close behavior পরীক্ষা করুন।
================================================================================
*/