// File: 01.CupertinoSwitch.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const SwitchApp());
class SwitchApp extends StatelessWidget {
  const SwitchApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: SwitchPage());
}
class SwitchPage extends StatefulWidget {
  const SwitchPage({super.key});
  @override
  State<SwitchPage> createState() => _SwitchPageState();
}
class _SwitchPageState extends State<SwitchPage> {
  bool _enabled = true;
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Cupertino Switch')),
    child: SafeArea(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      CupertinoFormRow(
        prefix: const Text('Notifications'),
        child: CupertinoSwitch(
          value: _enabled,
          activeTrackColor: CupertinoColors.systemTeal,
          onChanged: (value) => setState(() => _enabled = value),
        ),
      ),
      Text(_enabled ? 'Notifications are ON' : 'Notifications are OFF'),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoSwitch দিয়ে notification setting on/off করা হয়েছে। onChanged থেকে
নতুন value নিয়ে setState() UI update করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoSwitch একটি controlled boolean input।
2. value বর্তমান switch state নির্ধারণ করে।
3. onChanged নতুন boolean value দেয়।
4. setState() state update করে widget rebuild করে।
5. CupertinoFormRow label ও switch-কে একই row-তে সাজায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOSWITCH
================================================================================
CupertinoSwitch হলো iOS-style toggle control। এটি নিজে value সংরক্ষণ করে না;
parent state থেকে value পায় এবং পরিবর্তনের অনুরোধ onChanged callback-এ পাঠায়।
onChanged null হলে switch disabled থাকে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- value: bool; বর্তমান state, required।
- onChanged: ValueChanged<bool>?; পরিবর্তনের callback।
- activeTrackColor: Color?; on অবস্থার track color।
- inactiveTrackColor: Color?; off অবস্থার track color।
- thumbColor: Color?; thumb color।
- dragStartBehavior: DragStartBehavior; drag gesture শুরুর আচরণ।
- focusNode: FocusNode?; keyboard focus control।
- autofocus: bool; initial focus request।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ValueChanged<bool>: boolean value গ্রহণকারী callback।
- setState(): StatefulWidget rebuild করে।
- FocusNode: focus management।
- CupertinoFormRow: label ও control এক row-তে সাজায়।
- CupertinoFormSection: settings group তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- inactiveTrackColor পরিবর্তন করে off state পরীক্ষা করুন।
- onChanged null দিয়ে disabled state দেখুন।
- switch-এর value অন্য setting-এর সঙ্গে যুক্ত করুন।
- FocusNode দিয়ে keyboard navigation পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoSwitch
- CupertinoFormRow
- CupertinoFormSection
- StatefulWidget
- State
- FocusNode
- ValueChanged<bool>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Dark mode setting-এর জন্য switch তৈরি করুন।
2. on/off status Text-এ দেখান।
3. inactiveTrackColor পরিবর্তন করুন।
4. দ্বিতীয় switch যোগ করে independent state পরিচালনা করুন।
================================================================================
*/