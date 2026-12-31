// File: 01.Radio.dart
import 'package:material_ui/material_ui.dart';
enum Plan { basic, standard, premium }
void main() => runApp(const RadioApp());
class RadioApp extends StatelessWidget {
  const RadioApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: RadioPage());
}
class RadioPage extends StatefulWidget {
  const RadioPage({super.key});
  @override
  State<RadioPage> createState() => _RadioPageState();
}
class _RadioPageState extends State<RadioPage> {
  Plan? _selected = Plan.standard;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Radio Group')),
    body: RadioGroup<Plan>(
      groupValue: _selected,
      onChanged: (value) => setState(() => _selected = value),
      child: const Column(mainAxisSize: MainAxisSize.min, children: [
        RadioListTile<Plan>(value: Plan.basic, title: Text('Basic')),
        RadioListTile<Plan>(value: Plan.standard, title: Text('Standard')),
        RadioListTile<Plan>(value: Plan.premium, title: Text('Premium')),
      ]),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
RadioGroup দিয়ে Basic, Standard ও Premium থেকে একটি plan নির্বাচন করা হয়েছে।
একই group-এ একবারে একটি option selected থাকে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Plan enum type-safe radio values দেয়।
2. RadioGroup<Plan> selected value ও callback manage করে।
3. groupValue current selected enum value।
4. onChanged নতুন value দেয় এবং setState state update করে।
5. RadioListTile label ও radio control একসঙ্গে দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – RADIO
================================================================================
Radio হলো Material Design single-choice control। একই RadioGroup-এর radio
option-গুলোর মধ্যে একটিমাত্র selected থাকে। নতুন Flutter API-তে RadioGroup
ancestor groupValue ও onChanged manage করে; Radio widget-এ deprecated
groupValue/onChanged parameter ব্যবহার না করে RadioGroup pattern ব্যবহার করুন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RadioGroup<T>:
- groupValue: T?; current selected value।
- onChanged: ValueChanged<T?>?; selection callback।
- child: Widget; group subtree।

Radio<T>:
- value: T; option-এর value।
- toggleable: bool; selected radio আবার tap করলে null হতে পারে।
- fillColor: WidgetStateProperty<Color?>?; state-based color।
- materialTapTargetSize: MaterialTapTargetSize?; tap target size।
- autofocus: bool; initial focus request।

RadioListTile<T>:
- value: T; option value।
- title/subtitle: Widget?; label content।
- secondary: Widget?; opposite-side widget।
- controlAffinity: ListTileControlAffinity; radio position।
- selected: bool; tile selected appearance।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- RadioGroup<T>: group selection state।
- RadioListTile<T>: label-সহ radio row।
- RadioThemeData: radio theme।
- ValueChanged<T?>: callback type।
- FormField<T>: form-integrated selection।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- toggleable true করে selected option পুনরায় tap করুন।
- RadioListTile-এর বদলে Radio + Text ব্যবহার করুন।
- enum-এর বদলে String বা int value পরীক্ষা করুন।
- Form-এর মধ্যে radio group validate করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Radio
- RadioGroup
- RadioListTile
- RadioThemeData
- ListTileControlAffinity
- FormField
- ValueChanged

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি payment method-এর radio group তৈরি করুন।
2. selected plan Text-এ দেখান।
3. toggleable true করে পরীক্ষা করুন।
4. form validation-এ radio selection required করুন।
================================================================================
*/