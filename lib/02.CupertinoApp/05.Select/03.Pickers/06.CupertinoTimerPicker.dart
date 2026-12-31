// File: 06.CupertinoTimerPicker.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const TimerPickerApp());
class TimerPickerApp extends StatelessWidget {
  const TimerPickerApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal), home: TimerPickerPage());
}
class TimerPickerPage extends StatefulWidget {
  const TimerPickerPage({super.key});
  @override
  State<TimerPickerPage> createState() => _TimerPickerPageState();
}
class _TimerPickerPageState extends State<TimerPickerPage> {
  Duration _duration = const Duration(minutes: 5, seconds: 30);
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Timer Picker')),
    child: SafeArea(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text('Duration: ' + _duration.inMinutes.toString() + ' min ' +
        (_duration.inSeconds % 60).toString() + ' sec'),
      CupertinoTimerPicker(
        mode: CupertinoTimerPickerMode.hms,
        initialTimerDuration: _duration,
        minuteInterval: 1,
        secondInterval: 5,
        alignment: Alignment.center,
        onTimerDurationChanged: (value) => setState(() => _duration = value),
      ),
    ])),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTimerPicker দিয়ে countdown duration নির্বাচন করা হয়েছে। নির্বাচিত
Duration মিনিট ও সেকেন্ড হিসেবে উপরে দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. mode hms হলে hour, minute ও second column দেখায়।
2. initialTimerDuration picker-এর initial Duration।
3. minuteInterval ও secondInterval step নির্ধারণ করে।
4. alignment picker-এর alignment নির্ধারণ করে।
5. onTimerDurationChanged নতুন Duration ফেরত দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTIMERPICKER
================================================================================
CupertinoTimerPicker হলো duration নির্বাচন করার iOS-style wheel picker।
এটি wall-clock time নয়, বরং Duration value ফেরত দেয়। Countdown timer, workout
duration বা cooking timer-এর মতো ক্ষেত্রে ব্যবহার করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- mode: CupertinoTimerPickerMode; hms, hm বা ms।
- initialTimerDuration: Duration; initial duration।
- minuteInterval: int; minute step।
- secondInterval: int; second step।
- alignment: AlignmentGeometry; picker alignment।
- backgroundColor: Color?; picker background।
- onTimerDurationChanged: ValueChanged<Duration>; duration callback।
- changeReportingBehavior: ChangeReportingBehavior; callback reporting policy।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Duration: time span representation।
- CupertinoTimerPickerMode: timer picker mode enum।
- ChangeReportingBehavior: callback reporting policy।
- ValueChanged<Duration>: duration callback type।
- Stopwatch: elapsed time measure করে; countdown UI নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- mode hm ও ms দিয়ে column পরিবর্তন দেখুন।
- secondInterval 1, 5 ও 10 তুলনা করুন।
- initialTimerDuration পরিবর্তন করুন।
- selected Duration দিয়ে countdown logic আলাদা করে তৈরি করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTimerPicker
- CupertinoTimerPickerMode
- Duration
- ChangeReportingBehavior
- ValueChanged<Duration>
- CupertinoPageScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. 10 মিনিটের timer duration তৈরি করুন।
2. mode ms করে দেখুন।
3. secondInterval 10 করুন।
4. নির্বাচিত duration একটি summary Text-এ দেখান।
================================================================================
*/