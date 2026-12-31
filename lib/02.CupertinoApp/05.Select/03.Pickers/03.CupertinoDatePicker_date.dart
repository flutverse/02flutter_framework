// File: 03.CupertinoDatePicker_date.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const DateOnlyApp());
class DateOnlyApp extends StatelessWidget {
  const DateOnlyApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: DateOnlyPage());
}
class DateOnlyPage extends StatefulWidget {
  const DateOnlyPage({super.key});
  @override
  State<DateOnlyPage> createState() => _DateOnlyPageState();
}
class _DateOnlyPageState extends State<DateOnlyPage> {
  DateTime _selected = DateTime(2026, 9, 8);
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Date Picker')),
    child: SafeArea(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text('Selected: ' + _selected.year.toString() + '-' +
        _selected.month.toString().padLeft(2, '0') + '-' +
        _selected.day.toString().padLeft(2, '0')),
      SizedBox(
        height: 220,
        child: CupertinoDatePicker(
          mode: CupertinoDatePickerMode.date,
          initialDateTime: _selected,
          minimumDate: DateTime(2020, 1, 1),
          maximumDate: DateTime(2035, 12, 31),
          dateOrder: DatePickerDateOrder.dmy,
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
CupertinoDatePicker-এর date mode দিয়ে শুধু তারিখ নির্বাচন করা হয়েছে। নির্বাচিত
তারিখ উপরে year-month-day format-এ দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. mode date-only selection চালু করে।
2. initialDateTime শুরুতে নির্বাচিত date নির্ধারণ করে।
3. minimumDate ও maximumDate selectable date range সীমাবদ্ধ করে।
4. dateOrder date column-এর ক্রম নির্ধারণ করে।
5. onDateTimeChanged নতুন DateTime ফেরত দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINODATEPICKER DATE MODE
================================================================================
CupertinoDatePicker iOS-style wheel date/time selector। mode date হলে date
columns দেখায়। Picker নিজে selected value app state-এ সংরক্ষণ করে না; callback
থেকে value নিয়ে parent state-এ রাখতে হয়। initialDateTime অবশ্যই configured
minimumDate ও maximumDate-এর সীমার মধ্যে হওয়া উচিত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- mode: CupertinoDatePickerMode; date, time, dateAndTime বা monthYear।
- initialDateTime: DateTime; initial selection।
- minimumDate: DateTime?; earliest selectable date।
- maximumDate: DateTime?; latest selectable date।
- minimumYear: int; minimum year।
- maximumYear: int; maximum year।
- dateOrder: DatePickerDateOrder?; date columns-এর order।
- showDayOfWeek: bool; weekday column দেখায়।
- onDateTimeChanged: ValueChanged<DateTime>; selection callback।
- backgroundColor: Color?; picker background।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DateTime: date ও time value type।
- DatePickerDateOrder: date column ordering enum।
- CupertinoDatePickerMode: picker mode enum।
- ValueChanged<DateTime>: selection callback type।
- DateFormat: date format প্রয়োজন হলে intl package-এর API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- dateOrder dmy, mdy ও ymd তুলনা করুন।
- minimumDate ও maximumDate পরিবর্তন করুন।
- showDayOfWeek true করে দেখুন।
- selected date দিয়ে appointment form তৈরি করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoDatePicker
- CupertinoDatePickerMode
- DatePickerDateOrder
- DateTime
- ValueChanged<DateTime>
- CupertinoPageScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Date range 2024 থেকে 2030 করুন।
2. dateOrder পরিবর্তন করে পরীক্ষা করুন।
3. selected date একটি dialog-এ দেখান।
4. weekday display চালু করুন।
================================================================================
*/