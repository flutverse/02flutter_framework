// File: 01.Checkbox.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const CheckboxApp());
class CheckboxApp extends StatelessWidget {
  const CheckboxApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: CheckboxPage());
}
class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});
  @override
  State<CheckboxPage> createState() => _CheckboxPageState();
}
class _CheckboxPageState extends State<CheckboxPage> {
  bool? _value = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Checkbox')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Checkbox(
        value: _value,
        tristate: true,
        activeColor: Colors.teal,
        checkColor: Colors.white,
        onChanged: (value) => setState(() => _value = value),
      ),
      Text(_value == null ? 'Indeterminate' : _value! ? 'Checked' : 'Unchecked'),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Checkbox-এর tristate mode ব্যবহার করে checked, unchecked ও indeterminate—
তিনটি state দেখানো হয়েছে। Tap করলে state cycle করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. value current checkbox state; tristate true হলে null-ও হতে পারে।
2. tristate true করলে tap cycle false → true → null → false হয়।
3. onChanged নতুন bool? value দেয়।
4. setState() state update করে UI rebuild করে।
5. activeColor checked state-এর active color নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CHECKBOX
================================================================================
Checkbox হলো Material Design selection control। এটি সাধারণত independent
boolean option বা একাধিক option-এর selection-এর জন্য ব্যবহৃত হয়। এটি controlled
widget; value parent state-এ রাখতে হয়। tristate false হলে value bool, true হলে
bool? এবং null indeterminate state বোঝায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- value: bool?; selected state, required।
- onChanged: ValueChanged<bool?>?; state change callback।
- tristate: bool; null/indeterminate state allow করে।
- activeColor: Color?; legacy active color।
- fillColor: WidgetStateProperty<Color?>?; state-based fill color।
- checkColor: Color?; check mark color।
- overlayColor: WidgetStateProperty<Color?>?; interaction overlay।
- splashRadius: double?; splash radius।
- materialTapTargetSize: MaterialTapTargetSize?; tap target size।
- autofocus: bool; initial focus request।
- shape: ShapeBorder?; checkbox shape।
- side: BorderSide?; checkbox border।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CheckboxListTile: label-সহ checkbox row।
- CheckboxThemeData: app-level checkbox styling।
- WidgetStateProperty: state অনুযায়ী property value দেয়।
- ValueChanged<bool?>: checkbox callback type।
- FormField<bool>: form validation-এর জন্য checkbox state।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- tristate false করে শুধু true/false state পরীক্ষা করুন।
- fillColor দিয়ে selected/disabled state customize করুন।
- CheckboxListTile-এর সঙ্গে তুলনা করুন।
- FormField<bool> দিয়ে terms acceptance validate করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Checkbox
- CheckboxListTile
- CheckboxThemeData
- WidgetStateProperty
- FormField<bool>
- ValueChanged<bool?>
- MaterialTapTargetSize

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. tristate false করে normal checkbox তৈরি করুন।
2. checkbox state Text-এ দেখান।
3. fillColor customize করুন।
4. Terms and Conditions acceptance field তৈরি করুন।
================================================================================
*/