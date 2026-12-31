// File: 01.CupertinoPopupSurface.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const PopupSurfaceApp());
class PopupSurfaceApp extends StatelessWidget {
  const PopupSurfaceApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: PopupSurfacePage());
}
class PopupSurfacePage extends StatelessWidget {
  const PopupSurfacePage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Popup Surface')),
    child: SafeArea(child: Center(
      child: CupertinoPopupSurface(
        isSurfacePainted: true,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: const [
            Icon(CupertinoIcons.check_mark_circled_solid, size: 36,
              color: CupertinoColors.systemTeal),
            SizedBox(height: 12),
            Text('Cupertino popup content'),
          ]),
        ),
      ),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoPopupSurface-এর মধ্যে icon ও text রাখা হয়েছে। এটি Cupertino-style
popup background ও surface treatment দেয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoPopupSurface popup surface decoration দেয়।
2. isSurfacePainted true হলে surface background paint হয়।
3. child surface-এর ভিতরের content।
4. Padding content-এর চারপাশে spacing দেয়।
5. CupertinoPageScaffold page layout সরবরাহ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOPOPUPSURFACE
================================================================================
CupertinoPopupSurface হলো popup বা modal content-এর জন্য Cupertino-style
surface widget। এটি সাধারণত dialog ও popup-এর visual surface তৈরিতে ব্যবহৃত
হয়। এটি নিজে modal route বা dismiss behavior পরিচালনা করে না; route presentation
এর জন্য showCupertinoDialog বা showCupertinoModalPopup ব্যবহার করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- isSurfacePainted: bool; default popup surface background paint হবে কি না।
- child: Widget; surface-এর content, required।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoAlertDialog: Cupertino alert surface।
- CupertinoActionSheet: Cupertino action sheet।
- showCupertinoDialog(): dialog route দেখায়।
- showCupertinoModalPopup(): modal popup route দেখায়।
- DecoratedBox: custom decoration প্রয়োজন হলে ব্যবহার করা যায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- isSurfacePainted false করে পার্থক্য দেখুন।
- child-এর padding পরিবর্তন করুন।
- surface-কে showCupertinoModalPopup-এর builder-এ ব্যবহার করুন।
- dark ও light appearance-এ পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPopupSurface
- CupertinoAlertDialog
- CupertinoActionSheet
- showCupertinoDialog
- showCupertinoModalPopup
- DecoratedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. popup surface-এ একটি form বসান।
2. isSurfacePainted false করুন।
3. surface-কে modal popup-এর মধ্যে দেখান।
4. icon ও text পরিবর্তন করুন।
================================================================================
*/