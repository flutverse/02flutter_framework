import 'package:material_ui/material_ui.dart';

void main() => runApp(const DatePickerPracticeApp());

class DatePickerPracticeApp extends StatelessWidget {
  const DatePickerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DatePickerPracticePage(),
    );
  }
}

class DatePickerPracticePage extends StatefulWidget {
  const DatePickerPracticePage({super.key});

  @override
  State<DatePickerPracticePage> createState() => _DatePickerPracticePageState();
}

class _DatePickerPracticePageState extends State<DatePickerPracticePage> {
  DateTime? _selectedDate;

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());

    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? today,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
      currentDate: today,
      initialEntryMode: DatePickerEntryMode.calendar,
      initialDatePickerMode: DatePickerMode.day,
      helpText: 'Select a date',
      cancelText: 'Cancel',
      confirmText: 'Select',
    );

    if (!mounted || picked == null) return;

    setState(() => _selectedDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DatePicker Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _selectedDate == null
                  ? 'No date selected'
                  : 'Selected: ${_selectedDate!.year}-'
                      '${_selectedDate!.month.toString().padLeft(2, '0')}-'
                      '${_selectedDate!.day.toString().padLeft(2, '0')}',
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_month),
              label: const Text('Choose date'),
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

1. DateUtils.dateOnly(DateTime.now()) current date-এর time অংশ বাদ দেয়।
2. showDatePicker() Material date picker dialog open করে।
3. initialDate current selected date অথবা today।
4. firstDate/lastDate selectable date range define করে।
5. initialEntryMode calendar/input entry UI নির্ধারণ করে।
6. initialDatePickerMode day/year calendar starting view নির্ধারণ করে।
7. showDatePicker Future<DateTime?> return করে।
8. Cancel করলে result null হয়।
9. mounted check-এর পরে setState() selected date update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWDATEPICKER
================================================================================

📌 showDatePicker কী?
   - Flutter Material library-এর function; DatePickerDialog দেখায়।
   - এটি Widget constructor নয়।
   - User selected date Future<DateTime?> হিসেবে return করে।

📌 Important behavior:
   1. context, firstDate ও lastDate required।
   2. initialDate optional; null হলে currentDate-এর month দেখায়।
   3. initialDate অবশ্যই firstDate ও lastDate-এর মধ্যে থাকতে হবে।
   4. DateTime-এর time অংশ ignore হয়; date portion বিবেচনা করা হয়।
   5. lastDate firstDate-এর আগে হতে পারে না।
   6. selectableDayPredicate নির্দিষ্ট দিন select করতে দেয়/বন্ধ করে।
   7. initialDate predicate-এ selectable হতে হবে।
   8. Cancel/back/dismiss হলে null return হয়।
   9. builder দিয়ে dialog-এর ভিতরে Theme/InheritedWidget override করা যায়।
   10. State restoration-এর জন্য showDatePicker একা যথেষ্ট নয়; DatePickerDialog-কে restorable Navigator route দিয়ে open করতে হয়।

📌 শেখার লক্ষ্য:
   - showDatePicker call ও result handle করা।
   - Date range ও selectable predicate configure করা।
   - Calendar/input entry mode বোঝা।
   - CalendarDelegate ও localization customize করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHOWDATEPICKER
================================================================================

📌 Function:

Future<DateTime?> showDatePicker({
  required BuildContext context,
  DateTime? initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTime? currentDate,
  DatePickerEntryMode initialEntryMode = DatePickerEntryMode.calendar,
  SelectableDayPredicate? selectableDayPredicate,
  String? helpText,
  String? cancelText,
  String? confirmText,
  Locale? locale,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  TextDirection? textDirection,
  TransitionBuilder? builder,
  DatePickerMode initialDatePickerMode = DatePickerMode.day,
  String? errorFormatText,
  String? errorInvalidText,
  String? fieldHintText,
  String? fieldLabelText,
  TextInputType? keyboardType,
  Offset? anchorPoint,
  ValueChanged<DatePickerEntryMode>? onDatePickerModeChange,
  Icon? switchToInputEntryModeIcon,
  Icon? switchToCalendarEntryModeIcon,
  CalendarDelegate<DateTime> calendarDelegate =
      const GregorianCalendarDelegate(),
})

1. context → BuildContext
   - Required; dialog route-এর context।

2. initialDate → DateTime?
   - Initial selected date; null হলে currentDate month দেখায়।

3. firstDate → DateTime
   - Required; earliest selectable date।

4. lastDate → DateTime
   - Required; latest selectable date।

5. currentDate → DateTime?
   - Calendar-এ today highlight করে; null হলে DateTime.now()।

6. initialEntryMode → DatePickerEntryMode
   - Default calendar; calendar/input mode নির্বাচন।

7. selectableDayPredicate → SelectableDayPredicate?
   - কোন date selectable হবে তা নির্ধারণ করে।

8. helpText → String?
   - Dialog header help text।

9. cancelText/confirmText
   - Cancel/confirm button labels।

10. locale → Locale?
    - Date picker localization override।

11. barrierDismissible → bool
    - Default true; barrier tap করলে dialog dismiss হবে কি না।

12. barrierColor/barrierLabel
    - Dialog barrier appearance/semantics।

13. useRootNavigator → bool
    - Default true; root Navigator ব্যবহার করবে কি না।

14. routeSettings → RouteSettings?
    - Dialog route settings।

15. textDirection → TextDirection?
    - Dialog text direction।

16. builder → TransitionBuilder?
    - Dialog-এর চারপাশে inherited widget/theme wrap করে।

17. initialDatePickerMode → DatePickerMode
    - Default day; day/year selection view।

18. errorFormatText/errorInvalidText
    - Input mode date format/validity error messages।

19. fieldHintText/fieldLabelText
    - Input mode text field hint/label।

20. keyboardType → TextInputType?
    - Input mode keyboard configuration।

21. anchorPoint → Offset?
    - DisplayFeature split screen-এ dialog কোন sub-screen-এ open হবে।

22. onDatePickerModeChange
    - Calendar/input entry mode change callback।

23. switchToInputEntryModeIcon/switchToCalendarEntryModeIcon
    - Entry mode switch icons।

24. calendarDelegate → CalendarDelegate<DateTime>
    - Date interpretation, formatting ও navigation control করে।
    - Default GregorianCalendarDelegate।

📌 Return:
   - Future<DateTime?>।
   - Confirm করলে selected date; cancel/dismiss করলে null।

================================================================================
🇧🇩 4.1 DATEPICKERENTRYMODE – ENUM
================================================================================

1. DatePickerEntryMode.calendar
   - Calendar grid; input mode-এ switch করা যায়।

2. DatePickerEntryMode.input
   - Text input; calendar mode-এ switch করা যায়।

3. DatePickerEntryMode.calendarOnly
   - শুধু calendar; mode switch button নেই।

4. DatePickerEntryMode.inputOnly
   - শুধু text input; mode switch button নেই।

================================================================================
🇧🇩 4.2 DATEPICKERMODE – ENUM
================================================================================

1. DatePickerMode.day
   - Month/day grid দিয়ে শুরু হয়; default।

2. DatePickerMode.year
   - Year selection grid দিয়ে শুরু হয়।

================================================================================
🇧🇩 4.3 SELECTABLEDAYPREDICATE – CALLBACK
================================================================================

typedef SelectableDayPredicate = bool Function(DateTime day);

📌 Return:
   - true: date selectable।
   - false: date disabled।

📌 Example:

selectableDayPredicate: (day) {
  // Monday-Friday only.
  return day.weekday >= DateTime.monday &&
      day.weekday <= DateTime.friday;
},

📌 initialDate-ও predicate অনুযায়ী selectable হতে হবে।

================================================================================
🇧🇩 4.4 CALENDARDELEGATE<T> – RELATED API
================================================================================

📌 CalendarDelegate<T extends DateTime>
   - Date picker-এর calendar system behavior define করে।

1. GregorianCalendarDelegate()
   - Default Gregorian calendar implementation।

2. dateOnly(DateTime date) → DateTime
   - Time component বাদ দিয়ে date normalize করে।

3. now() → DateTime
   - Calendar system অনুযায়ী current date দেয়।

4. formatMediumDate(DateTime date, MaterialLocalizations localizations)
   - Localized medium date string তৈরি করে।

📌 Custom CalendarDelegate দিয়ে Nepali, Hijri, Buddhist ইত্যাদি calendar system support করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. DatePickerDialog
   - Material date picker dialog widget।

2. CalendarDatePicker
   - Calendar grid date selection widget।

3. InputDatePickerFormField
   - Text input দিয়ে date parse/validate করে।

4. showDateRangePicker()
   - Date range selection dialog।

5. DateTime
   - Date/time value class।

6. DateTimeRange<T>
   - Start/end date range model।

7. DateUtils
   - Date-only/month/year helper methods।

8. DatePickerThemeData
   - Date picker appearance configuration।

9. MaterialLocalizations
   - Localized date labels/formatting।

10. CalendarDelegate<DateTime>
    - Calendar system behavior।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Input mode

showDatePicker(
  context: context,
  firstDate: DateTime(2000),
  lastDate: DateTime(2100),
  initialDate: DateTime.now(),
  initialEntryMode: DatePickerEntryMode.input,
);

📌 B. Year selection mode

showDatePicker(
  context: context,
  firstDate: DateTime(2000),
  lastDate: DateTime(2100),
  initialDate: DateTime.now(),
  initialDatePickerMode: DatePickerMode.year,
);

📌 C. Weekdays only

showDatePicker(
  context: context,
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  initialDate: DateTime(2025, 1, 6),
  selectableDayPredicate: (day) =>
      day.weekday >= DateTime.monday &&
      day.weekday <= DateTime.friday,
);

📌 D. Custom dialog theme

showDatePicker(
  context: context,
  firstDate: DateTime(2000),
  lastDate: DateTime(2100),
  initialDate: DateTime.now(),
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

📌 E. Date-only normalization

final dateOnly = DateUtils.dateOnly(DateTime.now());

📌 F. Handle cancel

final picked = await showDatePicker(...);

if (picked == null) {
  // User cancelled or dismissed.
  return;
}

📌 G. State restoration
   - showDatePicker() নিজে restoration enable করে না।
   - DatePickerDialog-কে Navigator.restorablePush/ restorablePushNamed দিয়ে open করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIs
================================================================================

- showDatePicker
- DatePickerDialog
- CalendarDatePicker
- InputDatePickerFormField
- DatePickerEntryMode
- DatePickerMode
- SelectableDayPredicate
- CalendarDelegate<DateTime>
- GregorianCalendarDelegate
- DateTime
- DateTimeRange<T>
- DateUtils
- DatePickerThemeData
- MaterialLocalizations

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and choose a date.
2. Handle the null result when the dialog is cancelled.
3. Change firstDate and lastDate.
4. Start in DatePickerEntryMode.input.
5. Start in DatePickerMode.year.
6. Disable weekends using selectableDayPredicate.
7. Customize helpText/cancelText/confirmText.
8. Change locale and textDirection.
9. Apply a local DatePickerTheme through builder.
10. Explain the difference between showDatePicker and CalendarDatePicker.

================================================================================
*/
