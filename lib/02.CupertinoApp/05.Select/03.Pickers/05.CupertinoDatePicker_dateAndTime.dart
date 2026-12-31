// File: 05.CupertinoDatePicker_dateAndTime.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const DateTimeApp());
class DateTimeApp extends StatelessWidget {
  const DateTimeApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: DateTimePage());
}
class DateTimePage extends StatefulWidget {
  const DateTimePage({super.key});
  @override
  State<DateTimePage> createState() => _DateTimePageState();
}
class _DateTimePageState extends State<DateTimePage> {
  DateTime _selected = DateTime.now();
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Date & Time')),
    child: SafeArea(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(_selected.toLocal().toString().substring(0, 16)),
      SizedBox(
        height: 260,
        child: CupertinoDatePicker(
          mode: CupertinoDatePickerMode.dateAndTime,
          initialDateTime: _selected,
          minimumDate: DateTime(2025, 1, 1),
          maximumDate: DateTime(2035, 12, 31),
          minuteInterval: 15,
          use24hFormat: true,
          onDateTimeChanged: (value) => setState(() => _selected = value),
        ),
      ),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoDatePicker-এর dateAndTime mode দিয়ে একই picker-এ date ও time নির্বাচন
করা হয়েছে। নির্বাচিত DateTime উপরে live দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. mode dateAndTime হলে date এবং time columns দেখায়।
2. initialDateTime picker-এর initial selection।
3. minimumDate ও maximumDate date range সীমাবদ্ধ করে।
4. minuteInterval 15 মিনিটের ধাপ নির্ধারণ করে।
5. onDateTimeChanged নতুন date-time value দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – DATE AND TIME MODE
================================================================================
dateAndTime mode scheduling বা appointment-এর জন্য date এবং time একসঙ্গে
নির্বাচন করতে দেয়। Callback DateTime দেয়। Initial value-কে min/max range-এর
মধ্যে রাখতে হবে। minuteInterval অবশ্যই 60-কে নিঃশেষে ভাগ করতে পারে এমন
positive interval হওয়া উচিত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- mode: CupertinoDatePickerMode.dateAndTime; combined mode।
- initialDateTime: DateTime; initial selection।
- minimumDate / maximumDate: DateTime?; selectable date boundary।
- minuteInterval: int; minute step।
- use24hFormat: bool; 24-hour format।
- showDayOfWeek: bool; weekday column display।
- showTimeSeparator: bool; time separator।
- onDateTimeChanged: ValueChanged<DateTime>; change callback।
- changeReportingBehavior: ChangeReportingBehavior; callback policy।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoDatePickerMode: picker mode enum।
- DateTime: combined date-time value।
- ChangeReportingBehavior: callback reporting policy।
- DatePickerDateOrder: date column order।
- DateTime.toLocal(): local time representation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- minuteInterval 5, 10 ও 15 দিয়ে পরীক্ষা করুন।
- showDayOfWeek true করে weekday দেখুন।
- minimumDate ও maximumDate দিয়ে booking range তৈরি করুন।
- selected DateTime দিয়ে confirmation dialog দেখান।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoDatePicker
- CupertinoDatePickerMode
- DatePickerDateOrder
- ChangeReportingBehavior
- DateTime
- CupertinoPageScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Appointment date range নির্ধারণ করুন।
2. minuteInterval 30 করুন।
3. selected date-time formatted text-এ দেখান।
4. অতীতের date নির্বাচন বন্ধ করুন।
================================================================================
*/