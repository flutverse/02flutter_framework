// File: 02.Switch.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const MaterialSwitchApp());
class MaterialSwitchApp extends StatelessWidget {
  const MaterialSwitchApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: MaterialSwitchPage());
}
class MaterialSwitchPage extends StatefulWidget {
  const MaterialSwitchPage({super.key});
  @override
  State<MaterialSwitchPage> createState() => _MaterialSwitchPageState();
}
class _MaterialSwitchPageState extends State<MaterialSwitchPage> {
  bool _enabled = true;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Switch')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Switch(
        value: _enabled,
        onChanged: (value) => setState(() => _enabled = value),
        activeThumbColor: Colors.teal,
        activeTrackColor: Colors.teal.shade200,
        thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) =>
          Icon(states.contains(WidgetState.selected) ? Icons.check : Icons.close)),
      ),
      const SizedBox(height: 12),
      Text(_enabled ? 'Enabled' : 'Disabled'),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Switch দিয়ে একটি boolean setting on/off করা হয়েছে। State update হলে thumb ও
track-এর appearance পরিবর্তিত হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. value current boolean state।
2. onChanged নতুন bool value দেয়।
3. setState() parent state update করে।
4. activeThumbColor ও activeTrackColor selected state-এর color নির্ধারণ করে।
5. thumbIcon WidgetStateProperty দিয়ে selected state অনুযায়ী icon দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SWITCH
================================================================================
Switch হলো Material Design binary toggle control। এটি controlled widget:
parent value দেয় এবং onChanged নতুন value ফেরত দেয়। onChanged null হলে switch
disabled হয়। Settings-এর independent boolean preference-এর জন্য এটি উপযোগী।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- value: bool; current switch state।
- onChanged: ValueChanged<bool>?; state change callback।
- activeColor: Color?; legacy active color।
- activeThumbColor: Color?; active thumb color।
- activeTrackColor: Color?; active track color।
- inactiveThumbColor: Color?; inactive thumb color।
- inactiveTrackColor: Color?; inactive track color।
- thumbIcon: WidgetStateProperty<Icon?>?; state-based thumb icon।
- trackOutlineColor: WidgetStateProperty<Color?>?; track border color।
- trackOutlineWidth: WidgetStateProperty<double?>?; border width।
- focusNode: FocusNode?; focus control।
- autofocus: bool; initial focus request।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- SwitchListTile: label-সহ switch row।
- SwitchThemeData: app-level switch styling।
- WidgetStateProperty: state-based property।
- ValueChanged<bool>: change callback।
- setState(): UI state update।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- onChanged null করে disabled state দেখুন।
- SwitchListTile দিয়ে setting row তৈরি করুন।
- inactiveTrackColor ও thumbIcon customize করুন।
- FocusNode দিয়ে keyboard focus পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Switch
- SwitchListTile
- SwitchThemeData
- WidgetStateProperty
- FocusNode
- ValueChanged<bool>
- StatefulWidget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Dark mode toggle তৈরি করুন।
2. selected status Text-এ দেখান।
3. SwitchListTile দিয়ে notification setting তৈরি করুন।
4. disabled state-এর appearance পরীক্ষা করুন।
================================================================================
*/