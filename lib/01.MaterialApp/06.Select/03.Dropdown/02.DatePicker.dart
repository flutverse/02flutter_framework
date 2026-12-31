// File: 02.DatePicker.dart
import 'package:flutter/material.dart';
void main() => runApp(const SelectDateApp());
class SelectDateApp extends StatelessWidget {
  const SelectDateApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false, home: SelectDatePage());
}
class SelectDatePage extends StatefulWidget {
  const SelectDatePage({super.key});
  @override
  State<SelectDatePage> createState() => _SelectDatePageState();
}
class _SelectDatePageState extends State<SelectDatePage> {
  DateTime? _date;
  Future<void> _chooseDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? today,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035, 12, 31),
      currentDate: today,
    );
    if (!mounted || picked == null) return;
    setState(() => _date = picked);
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Date Selection')),
    body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
      Text(_date == null ? 'No date selected' : 'Selected: ' + _date!.year.toString() + '-' + _date!.month.toString().padLeft(2, '0') + '-' + _date!.day.toString().padLeft(2, '0')),
      const SizedBox(height: 16),
      FilledButton.icon(
        onPressed: _chooseDate,
        icon: const Icon(Icons.calendar_month),
        label: const Text('Choose date'),
      ),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showDatePicker() দিয়ে Material date picker dialog দেখানো হয়েছে। User date
select করলে selected DateTime page-এ দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. DateUtils.dateOnly() আজকের date থেকে time অংশ বাদ দেয়।
2. showDatePicker() date picker dialog open করে।
3. initialDate picker-এর initial selection।
4. firstDate ও lastDate selectable range নির্ধারণ করে।
5. currentDate calendar-এ আজকের দিন highlight করে।
6. Future<DateTime?> result দেয়; cancel করলে null।
7. mounted check-এর পর setState() selected date update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWDATEPICKER
================================================================================
showDatePicker হলো function, widget constructor নয়। এটি DatePickerDialog
modal route-এ দেখায় এবং selected DateTime ফেরত দেয়। initialDate অবশ্যই
firstDate ও lastDate-এর মধ্যে হতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- context: BuildContext; required Navigator/theme context।
- initialDate: DateTime; initial selection।
- firstDate: DateTime; earliest selectable date।
- lastDate: DateTime; latest selectable date।
- currentDate: DateTime?; today highlight।
- initialEntryMode: DatePickerEntryMode; calendar/input mode।
- initialDatePickerMode: DatePickerMode; day/year view।
- helpText: String?; dialog heading।
- cancelText/confirmText: String?; action labels।
- selectableDayPredicate: SelectableDayPredicate?; allowed date filter।
- builder: TransitionBuilder?; dialog subtree customization।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DatePickerDialog: date picker dialog widget।
- DatePickerEntryMode: calendar/input enum।
- DatePickerMode: day/year enum।
- DateUtils.dateOnly(): date-only value।
- DateTime: date/time value type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- selectableDayPredicate দিয়ে weekend disable করুন।
- initialEntryMode.input দিয়ে text entry পরীক্ষা করুন।
- builder দিয়ে dialog theme override করুন।
- selected date-এর weekday দেখান।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================
- showDatePicker
- DatePickerDialog
- DatePickerEntryMode
- DatePickerMode
- DateUtils
- DateTime
- SelectableDayPredicate

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Date range 2024–2030 করুন।
2. Weekend selection disable করুন।
3. selected date formatted text-এ দেখান।
4. Cancel করলে আগের selected date অক্ষত রাখুন।
================================================================================
*/