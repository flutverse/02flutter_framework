// File: 03.TimePicker.dart
import 'package:material_ui/material_ui.dart';
void main() => runApp(const SelectTimeApp());
class SelectTimeApp extends StatelessWidget {
  const SelectTimeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SelectTimePage());
}
class SelectTimePage extends StatefulWidget {
  const SelectTimePage({super.key});
  @override
  State<SelectTimePage> createState() => _SelectTimePageState();
}
class _SelectTimePageState extends State<SelectTimePage> {
  TimeOfDay? _time;
  Future<void> _chooseTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.dial,
      helpText: 'Choose a time',
    );
    if (!mounted || picked == null) return;
    setState(() => _time = picked);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Time Selection')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text(_time?.format(context) ?? 'No time selected'),
      const SizedBox(height: 16),
      FilledButton.icon(
        onPressed: _chooseTime,
        icon: const Icon(Icons.access_time),
        label: const Text('Choose time'),
      ),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showTimePicker() দিয়ে Material time picker dialog দেখানো হয়েছে। User time
select করলে TimeOfDay page-এ দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. TimeOfDay.now() current local hour/minute দেয়।
2. showTimePicker() time picker dialog open করে।
3. initialTime picker-এর initial selection।
4. initialEntryMode dial বা text input mode নির্ধারণ করে।
5. showTimePicker Future<TimeOfDay?> ফেরত দেয়।
6. Cancel/dismiss করলে null result আসে।
7. TimeOfDay.format(context) localized time text তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWTIMEPICKER
================================================================================
showTimePicker হলো function, widget constructor নয়। এটি TimePickerDialog
modal route-এ দেখায় এবং selected TimeOfDay ফেরত দেয়। TimeOfDay শুধু hour ও
minute ধারণ করে; date ধারণ করে না।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- context: BuildContext; required Navigator/theme context।
- initialTime: TimeOfDay; initial selection, required।
- initialEntryMode: TimePickerEntryMode; dial/input mode।
- builder: TransitionBuilder?; dialog subtree customization।
- barrierDismissible: bool; barrier tap-এ dismiss হবে কি না।
- barrierColor: Color?; modal barrier color।
- routeSettings: RouteSettings?; route metadata।
- helpText: String?; dialog heading।
- cancelText/confirmText: String?; action labels।
- hourLabelText/minuteLabelText: String?; input field labels।
- orientation: Orientation?; dialog orientation override।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TimePickerDialog: time picker dialog widget।
- TimePickerEntryMode: dial/input enum।
- TimeOfDay: hour/minute value object।
- TimeOfDay.format(context): localized display string।
- showDatePicker(): date selection counterpart।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- initialEntryMode.input দিয়ে text input পরীক্ষা করুন।
- builder দিয়ে 24-hour format theme configure করুন।
- selected time-এর hour ও minute আলাদা দেখান।
- TimeOfDay তুলনা করে opening hours validate করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================
- showTimePicker
- TimePickerDialog
- TimePickerEntryMode
- TimeOfDay
- TransitionBuilder
- RouteSettings
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Appointment time নির্বাচন করুন।
2. selected hour ও minute আলাদা দেখান।
3. input entry mode পরীক্ষা করুন।
4. business hours-এর বাইরে selection হলে warning দেখান।
================================================================================
*/