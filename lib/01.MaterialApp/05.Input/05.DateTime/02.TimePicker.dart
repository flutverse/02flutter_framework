import 'package:material_ui/material_ui.dart';

void main() => runApp(const TimePickerPracticeApp());

class TimePickerPracticeApp extends StatelessWidget {
  const TimePickerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TimePickerPracticePage(),
    );
  }
}

class TimePickerPracticePage extends StatefulWidget {
  const TimePickerPracticePage({super.key});

  @override
  State<TimePickerPracticePage> createState() => _TimePickerPracticePageState();
}

class _TimePickerPracticePageState extends State<TimePickerPracticePage> {
  TimeOfDay? _selectedTime;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.dial,
      helpText: 'Select time',
      cancelText: 'Cancel',
      confirmText: 'Select',
    );

    if (!mounted || picked == null) return;

    setState(() => _selectedTime = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TimePicker Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _selectedTime?.format(context) ?? 'No time selected',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _pickTime,
              icon: const Icon(Icons.access_time),
              label: const Text('Choose time'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. TimeOfDay.now() current local hour/minute দেয়।
2. showTimePicker() Material time picker dialog open করে।
3. initialTime picker-এর initial time নির্ধারণ করে।
4. initialEntryMode dial/input UI নির্বাচন করে।
5. showTimePicker Future<TimeOfDay?> return করে।
6. Cancel/dismiss করলে result null হয়।
7. TimeOfDay.format(context) localized time string তৈরি করে।
8. mounted check-এর পরে setState() selected time update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWTIMEPICKER
================================================================================

📌 showTimePicker কী?
   - Flutter Material library-এর function; TimePickerDialog দেখায়।
   - এটি Widget constructor নয়।
   - User selected time Future<TimeOfDay?> হিসেবে return করে।

📌 Important behavior:
   1. context ও initialTime required।
   2. initialTime null হতে পারে না।
   3. Cancel/back/dismiss করলে null return হয়।
   4. TimeOfDay hour/minute ধারণ করে; date ধারণ করে না।
   5. Entry mode dial বা text input হতে পারে।
   6. builder দিয়ে dialog-এর ভিতরে Theme/InheritedWidget override করা যায়।
   7. useRootNavigator দিয়ে কোন Navigator-এ dialog open হবে নির্ধারণ করা যায়।
   8. orientation দিয়ে dial layout portrait/landscape preference দেওয়া যায়।
   9. TimeOfDay.format(context) locale অনুযায়ী 12/24-hour display করে।
   10. State restoration-এর জন্য TimePickerDialog-কে restorable Navigator route দিয়ে open করো।

📌 শেখার লক্ষ্য:
   - showTimePicker call ও result handle করা।
   - TimeOfDay class ব্যবহার করা।
   - Dial/input entry mode বোঝা।
   - TimePickerTheme ও localization customize করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHOWTIMEPICKER
================================================================================

📌 Function:

Future<TimeOfDay?> showTimePicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  TransitionBuilder? builder,
  bool useRootNavigator = true,
  String? barrierLabel,
  bool barrierDismissible = true,
  Color? barrierColor,
  RouteSettings? routeSettings,
  TimePickerEntryMode initialEntryMode = TimePickerEntryMode.dial,
  String? cancelText,
  String? confirmText,
  String? helpText,
  String? errorInvalidText,
  String? hourLabelText,
  String? minuteLabelText,
  EntryModeChangeCallback? onEntryModeChanged,
  Offset? anchorPoint,
  Orientation? orientation,
  Icon? switchToInputEntryModeIcon,
  Icon? switchToTimerEntryModeIcon,
  bool emptyInitialInput = false,
})

1. context → BuildContext
   - Required; dialog route context।

2. initialTime → TimeOfDay
   - Required; initial displayed hour/minute।

3. builder → TransitionBuilder?
   - Dialog-এর চারপাশে Theme/InheritedWidget wrap করে।

4. useRootNavigator → bool
   - Default true; root Navigator ব্যবহার করবে কি না।

5. barrierLabel → String?
   - Modal barrier accessibility label।

6. barrierDismissible → bool
   - Default true; barrier tap করলে dialog dismiss হবে কি না।

7. barrierColor → Color?
   - Modal barrier color।

8. routeSettings → RouteSettings?
   - Dialog route settings।

9. initialEntryMode → TimePickerEntryMode
   - Default dial; dial/input mode।

10. cancelText/confirmText
    - Dialog action labels।

11. helpText → String?
    - Dialog header/help text।

12. errorInvalidText → String?
    - Invalid time input error message।

13. hourLabelText/minuteLabelText
    - Input mode hour/minute field labels।

14. onEntryModeChanged → EntryModeChangeCallback?
    - Entry mode change callback।

15. anchorPoint → Offset?
    - DisplayFeature split screen-এ dialog কোন sub-screen-এ open হবে।

16. orientation → Orientation?
    - Dial orientation preference।

17. switchToInputEntryModeIcon
    - Dial থেকে input mode switch icon।

18. switchToTimerEntryModeIcon
    - Input থেকে dial mode switch icon।

19. emptyInitialInput → bool
    - Default false; input mode-এ initial time fields empty থাকবে কি না।

📌 Return:
   - Future<TimeOfDay?>।
   - Confirm করলে selected time; cancel/dismiss করলে null।

================================================================================
🇧🇩 4.1 TIMEPICKERENTRYMODE – ENUM
================================================================================

1. TimePickerEntryMode.dial
   - Clock dial; default।

2. TimePickerEntryMode.input
   - Text input fields; dial mode-এ switch করা যায়।

3. TimePickerEntryMode.dialOnly
   - শুধু dial; entry mode switch button নেই।

4. TimePickerEntryMode.inputOnly
   - শুধু text input; entry mode switch button নেই।

================================================================================
🇧🇩 4.2 TIMEOFDAY – IMPORTANT CONSTRUCTORS
================================================================================

1. TimeOfDay({required int hour, required int minute})
   - Explicit hour/minute দিয়ে time তৈরি করে।

2. TimeOfDay.now()
   - Current local time তৈরি করে।

3. TimeOfDay.fromDateTime(DateTime time)
   - DateTime থেকে hour/minute নেয়; date information রাখে না।

================================================================================
🇧🇩 4.3 TIMEOFDAY – IMPORTANT PROPERTIES
================================================================================

1. hour → int
   - 24-hour format hour: 0–23।

2. minute → int
   - Minute: 0–59।

3. period → DayPeriod
   - AM/PM period।

4. hourOfPeriod → int
   - 12-hour format hour।

5. periodOffset → int
   - AM/PM conversion offset।

================================================================================
🇧🇩 4.4 TIMEOFDAY – IMPORTANT METHODS
================================================================================

1. format(BuildContext context) → String
   - Locale অনুযায়ী time format করে।

2. replacing({int? hour, int? minute}) → TimeOfDay
   - Selected hour/minute replace করে নতুন TimeOfDay দেয়।

3. isBefore(TimeOfDay other) → bool
   - অন্য time-এর আগে কি না compare করে।

4. toString() → String
   - TimeOfDay description দেয়।

📌 TimeOfDay date/time-zone ধারণ করে না; এটি শুধু hour/minute value।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TimePickerDialog
   - Material time picker dialog widget।

2. TimeOfDay
   - Hour/minute value class।

3. TimePickerEntryMode
   - Dial/input mode enum।

4. DayPeriod
   - AM/PM enum।

5. TimePickerThemeData
   - Time picker appearance configuration।

6. showDatePicker()
   - Date selection dialog।

7. DateTime
   - Full date/time value class।

8. MaterialLocalizations
   - Locale-aware time formatting।

9. Navigator
   - Dialog route management।

10. Theme
    - Dialog theme configuration।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Input mode

showTimePicker(
  context: context,
  initialTime: TimeOfDay.now(),
  initialEntryMode: TimePickerEntryMode.input,
);

📌 B. 24-hour format

MaterialApp(
  builder: (context, child) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
      child: child!,
    );
  },
);

📌 C. Custom dialog theme

showTimePicker(
  context: context,
  initialTime: TimeOfDay.now(),
  builder: (context, child) {
    final theme = Theme.of(context);

    return Theme(
      data: theme.copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      child: child!,
    );
  },
);

📌 D. Compare times

final morning = const TimeOfDay(hour: 9, minute: 0);
final evening = const TimeOfDay(hour: 18, minute: 30);

final isMorningBeforeEvening = morning.isBefore(evening);

📌 E. Replace minute

final updated = TimeOfDay.now().replacing(minute: 30);

📌 F. Handle cancel

final picked = await showTimePicker(...);

if (picked == null) {
  // User cancelled or dismissed.
  return;
}

📌 G. DateTime conversion
   - TimeOfDay.fromDateTime() date portion discard করে।
   - Date + Time একসঙ্গে দরকার হলে selected date-এর সঙ্গে hour/minute combine করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIs
================================================================================

- showTimePicker
- TimePickerDialog
- TimeOfDay
- TimePickerEntryMode
- DayPeriod
- TimePickerThemeData
- MaterialLocalizations
- DateTime
- showDatePicker
- Navigator
- Theme

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and choose a time.
2. Handle null when the dialog is cancelled.
3. Start in TimePickerEntryMode.input.
4. Start in dialOnly/inputOnly mode.
5. Change helpText/cancelText/confirmText.
6. Force 24-hour format.
7. Customize dialog colors with builder.
8. Compare two TimeOfDay values.
9. Combine selected date and time into DateTime.
10. Explain the difference between TimeOfDay and DateTime.

================================================================================
*/
