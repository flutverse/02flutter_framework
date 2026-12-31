// File: 02.CheckboxListTile.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const CheckboxTileApp());
class CheckboxTileApp extends StatelessWidget {
  const CheckboxTileApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: CheckboxTilePage());
}
class CheckboxTilePage extends StatefulWidget {
  const CheckboxTilePage({super.key});
  @override
  State<CheckboxTilePage> createState() => _CheckboxTilePageState();
}
class _CheckboxTilePageState extends State<CheckboxTilePage> {
  bool _accepted = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('CheckboxListTile')),
    body: Center(child: CheckboxListTile(
      value: _accepted,
      onChanged: (value) => setState(() => _accepted = value ?? false),
      title: const Text('Accept terms'),
      subtitle: const Text('Please review the terms before continuing.'),
      secondary: const Icon(Icons.description_outlined),
      controlAffinity: ListTileControlAffinity.leading,
      activeColor: Colors.teal,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
    )),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CheckboxListTile label, subtitle ও secondary icon-সহ checkbox row তৈরি করে।
Tap করলে accepted state update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. value checkbox-এর current boolean state।
2. onChanged নতুন bool? value দেয়।
3. title প্রধান label এবং subtitle অতিরিক্ত বর্ণনা।
4. secondary trailing/leading side-এ অতিরিক্ত widget।
5. controlAffinity checkbox কোন পাশে থাকবে তা নির্ধারণ করে।
6. contentPadding row-এর horizontal/vertical spacing নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CHECKBOXLISTTILE
================================================================================
CheckboxListTile হলো ListTile layout-সহ Checkbox। এটি label, subtitle ও
secondary widget-এর সঙ্গে selection control দেখায়। পুরো tile সাধারণত tap target
হিসেবে কাজ করে। এটি controlled widget; parent state-এ value সংরক্ষণ করতে হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- value: bool?; current checkbox value।
- onChanged: ValueChanged<bool?>?; change callback।
- tristate: bool; null state allow করে।
- title: Widget?; main label।
- subtitle: Widget?; supporting text।
- secondary: Widget?; opposite side-এর widget।
- isThreeLine: bool; three-line tile layout।
- dense: bool?; compact layout।
- controlAffinity: ListTileControlAffinity; control position।
- contentPadding: EdgeInsetsGeometry?; tile padding।
- selected: bool; selected visual state।
- activeColor: Color?; active control color।
- checkboxShape: OutlinedBorder?; checkbox shape।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Checkbox: standalone checkbox।
- ListTile: list row layout।
- ListTileControlAffinity: leading/trailing/platform position enum।
- CheckboxThemeData: checkbox theme configuration।
- MergeSemantics: tile-এর semantics merge করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- controlAffinity.trailing করে checkbox ডান পাশে দেখুন।
- isThreeLine true করে subtitle wrapping পরীক্ষা করুন।
- secondary icon পরিবর্তন করুন।
- tristate true করে nullable state manage করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CheckboxListTile
- Checkbox
- ListTile
- ListTileControlAffinity
- CheckboxThemeData
- MergeSemantics
- WidgetStateProperty

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Privacy policy acceptance tile তৈরি করুন।
2. controlAffinity পরিবর্তন করুন।
3. subtitle ও secondary icon customize করুন।
4. selected state-এর visual style পরীক্ষা করুন।
================================================================================
*/