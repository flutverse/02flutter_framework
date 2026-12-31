// File: 04.CupertinoDatePicker_time.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const TimeOnlyApp());
class TimeOnlyApp extends StatelessWidget {
  const TimeOnlyApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: TimeOnlyPage());
}
class TimeOnlyPage extends StatefulWidget {
  const TimeOnlyPage({super.key});
  @override
  State<TimeOnlyPage> createState() => _TimeOnlyPageState();
}
class _TimeOnlyPageState extends State<TimeOnlyPage> {
  DateTime _selected = DateTime(2026, 9, 8, 9, 30);
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Time Picker')),
    child: SafeArea(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text('Selected time: ' + _selected.hour.toString().padLeft(2, '0') +
        ':' + _selected.minute.toString().padLeft(2, '0')),
      SizedBox(
        height: 200,
        child: CupertinoDatePicker(
          mode: CupertinoDatePickerMode.time,
          initialDateTime: _selected,
          minuteInterval: 5,
          use24hFormat: true,
          showTimeSeparator: true,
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
CupertinoDatePicker-এর time mode দিয়ে শুধু সময় নির্বাচন করা হয়েছে। Minute
interval 5 হওয়ায় পাঁচ মিনিটের ধাপে নির্বাচন করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. mode time-only picker দেখায়।
2. initialDateTime initial time নির্ধারণ করে।
3. minuteInterval minute selection-এর step নির্ধারণ করে।
4. use24hFormat 24-hour বা 12-hour display বেছে নেয়।
5. showTimeSeparator hour ও minute-এর মাঝে separator দেখায়।
6. onDateTimeChanged নতুন DateTime ফেরত দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINODATEPICKER TIME MODE
================================================================================
time mode-এ CupertinoDatePicker hour এবং minute নির্বাচন করায়। Callback-এর
value DateTime হলেও এই mode-এ ব্যবহারকারীর মূল নির্বাচন হলো time অংশ।
minuteInterval সাধারণত 1, 5, 10, 15, 20 বা 30-এর মতো 60-এর divisor হওয়া উচিত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- mode: CupertinoDatePickerMode.time; time-only mode।
- initialDateTime: DateTime; initial time।
- minuteInterval: int; minute step।
- use24hFormat: bool; 24-hour format।
- showTimeSeparator: bool; time separator দেখায়।
- onDateTimeChanged: ValueChanged<DateTime>; callback।
- backgroundColor: Color?; picker background।
- changeReportingBehavior: ChangeReportingBehavior; callback reporting policy।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoDatePickerMode: date/time mode enum।
- DateTime: date-time value।
- ChangeReportingBehavior: callback reporting behavior।
- ValueChanged<DateTime>: selection callback।
- CupertinoTimerPicker: duration নির্বাচন করার আলাদা picker।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- minuteInterval 1, 10 ও 15 দিয়ে তুলনা করুন।
- use24hFormat false করে AM/PM display পরীক্ষা করুন।
- showTimeSeparator false করে দেখুন।
- selected time দিয়ে reminder form তৈরি করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoDatePicker
- CupertinoDatePickerMode
- ChangeReportingBehavior
- DateTime
- CupertinoTimerPicker
- CupertinoPageScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. 12-hour format চালু করুন।
2. minuteInterval 15 করুন।
3. নির্বাচিত সময় Text-এ live দেখান।
4. একটি time reminder UI তৈরি করুন।
================================================================================
*/