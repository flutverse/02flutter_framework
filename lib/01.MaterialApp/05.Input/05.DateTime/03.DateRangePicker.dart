import 'package:material_ui/material_ui.dart';

void main() => runApp(const DateRangePickerPracticeApp());

class DateRangePickerPracticeApp extends StatelessWidget {
  const DateRangePickerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DateRangePickerPracticePage(),
    );
  }
}

class DateRangePickerPracticePage extends StatefulWidget {
  const DateRangePickerPracticePage({super.key});

  @override
  State<DateRangePickerPracticePage> createState() =>
      _DateRangePickerPracticePageState();
}

class _DateRangePickerPracticePageState
    extends State<DateRangePickerPracticePage> {
  DateTimeRange<DateTime>? _selectedRange;

  Future<void> _pickRange() async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _selectedRange,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035, 12, 31),
      currentDate: DateUtils.dateOnly(DateTime.now()),
      initialEntryMode: DatePickerEntryMode.calendar,
      helpText: 'Select date range',
      cancelText: 'Cancel',
      confirmText: 'Save',
      saveText: 'Save range',
      fieldStartHintText: 'Start date',
      fieldEndHintText: 'End date',
    );

    if (!mounted || picked == null) return;

    setState(() => _selectedRange = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DateRangePicker Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _selectedRange == null
                  ? 'No range selected'
                  : '${_selectedRange!.start.toString().split(' ').first}'
                      '  →  '
                      '${_selectedRange!.end.toString().split(' ').first}',
            ),
            const SizedBox(height: 12),
            if (_selectedRange != null)
              Text('Duration: ${_selectedRange!.duration.inDays + 1} days'),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _pickRange,
              icon: const Icon(Icons.date_range),
              label: const Text('Choose date range'),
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

1. DateTimeRange<DateTime> selected start/end dates ধারণ করে।
2. showDateRangePicker() Material date range picker dialog open করে।
3. initialDateRange আগের selected range restore করে।
4. firstDate/lastDate allowed date boundary define করে।
5. currentDate calendar-এ today highlight করে।
6. initialEntryMode calendar/input entry mode নির্বাচন করে।
7. showDateRangePicker Future<DateTimeRange<DateTime>?> return করে।
8. Cancel/dismiss করলে result null হয়।
9. DateTimeRange.duration start থেকে end পর্যন্ত duration দেয়।
10. mounted check-এর পরে setState() selected range update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHOWDATERANGEPICKER
================================================================================

📌 showDateRangePicker কী?
   - Flutter Material library-এর function; full-screen modal date range picker দেখায়।
   - এটি Widget constructor নয়।
   - User selected start/end date DateTimeRange<DateTime> হিসেবে return করে।

📌 Important behavior:
   1. context, firstDate ও lastDate required।
   2. initialDateRange optional।
   3. initialDateRange.start অবশ্যই end-এর আগে বা সমান হতে হবে।
   4. Start ও end date দুটোই firstDate/lastDate range-এর মধ্যে থাকতে হবে।
   5. DateTime-এর time অংশ ignore হয়; date portion বিবেচনা করা হয়।
   6. selectableDayPredicate start/end এবং selected range context পায়।
   7. initialDateRange-এর start/end দুটোই predicate অনুযায়ী selectable হতে হবে।
   8. Cancel/back/dismiss করলে null return হয়।
   9. builder দিয়ে dialog-এর ভিতরে Theme/InheritedWidget wrap করা যায়।
   10. State restoration-এর জন্য DateRangePickerDialog-কে restorable Navigator route দিয়ে open করো।

📌 শেখার লক্ষ্য:
   - showDateRangePicker call ও result handle করা।
   - DateTimeRange model ব্যবহার করা।
   - Date boundaries ও range predicate configure করা।
   - CalendarDelegate ও localization customize করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHOWDATERANGEPICKER
================================================================================

📌 Function:

Future<DateTimeRange<DateTime>?> showDateRangePicker({
  required BuildContext context,
  DateTimeRange<DateTime>? initialDateRange,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTime? currentDate,
  DatePickerEntryMode initialEntryMode = DatePickerEntryMode.calendar,
  String? helpText,
  String? cancelText,
  String? confirmText,
  String? saveText,
  String? errorFormatText,
  String? errorInvalidText,
  String? errorInvalidRangeText,
  String? fieldStartHintText,
  String? fieldEndHintText,
  String? fieldStartLabelText,
  String? fieldEndLabelText,
  Locale? locale,
  bool barrierDismissible = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  TextDirection? textDirection,
  TransitionBuilder? builder,
  Offset? anchorPoint,
  TextInputType keyboardType = TextInputType.datetime,
  Icon? switchToInputEntryModeIcon,
  Icon? switchToCalendarEntryModeIcon,
  SelectableDayForRangePredicate? selectableDayPredicate,
  CalendarDelegate<DateTime> calendarDelegate =
      const GregorianCalendarDelegate(),
})

1. context → BuildContext
   - Required; dialog route context।

2. initialDateRange → DateTimeRange<DateTime>?
   - Initial selected start/end range।

3. firstDate → DateTime
   - Required; earliest allowed date।

4. lastDate → DateTime
   - Required; latest allowed date।

5. currentDate → DateTime?
   - Calendar-এ today highlight; null হলে current date।

6. initialEntryMode → DatePickerEntryMode
   - Default calendar; calendar/input mode।

7. helpText → String?
   - Dialog header/help text।

8. cancelText/confirmText/saveText
   - Dialog action labels।

9. errorFormatText → String?
   - Invalid date format error।

10. errorInvalidText → String?
    - Unselectable date error।

11. errorInvalidRangeText → String?
    - Invalid start/end range error।

12. fieldStartHintText/fieldEndHintText
    - Start/end input field hint text।

13. fieldStartLabelText/fieldEndLabelText
    - Start/end input field labels।

14. locale → Locale?
    - Date picker localization।

15. barrierDismissible → bool
    - Default true; barrier tap dismiss behavior।

16. barrierColor/barrierLabel
    - Modal barrier appearance/accessibility।

17. useRootNavigator → bool
    - Default true; root Navigator use করবে কি না।

18. routeSettings → RouteSettings?
    - Dialog route settings।

19. textDirection → TextDirection?
    - LTR/RTL text direction।

20. builder → TransitionBuilder?
    - Dialog-এর চারপাশে Theme/InheritedWidget wrap করে।

21. anchorPoint → Offset?
    - DisplayFeature split screen-এ dialog কোন sub-screen-এ open হবে।

22. keyboardType → TextInputType
    - Default TextInputType.datetime।

23. switchToInputEntryModeIcon/switchToCalendarEntryModeIcon
    - Calendar/input mode switch icons।

24. selectableDayPredicate → SelectableDayForRangePredicate?
    - Range selection-এর জন্য selectable days define করে।

25. calendarDelegate → CalendarDelegate<DateTime>
    - Calendar date interpretation/formatting/navigation control করে।

📌 Return:
   - Future<DateTimeRange<DateTime>?>।
   - Save করলে range; cancel/dismiss করলে null।

================================================================================
🇧🇩 4.1 SELECTABLEDAYFORRANGEPREDICATE – CALLBACK
================================================================================

typedef SelectableDayForRangePredicate = bool Function(
  DateTime day,
  DateTime? selectedStartDay,
  DateTime? selectedEndDay,
);

1. day → DateTime
   - Current candidate day।

2. start → DateTime
   - Current range start date।

3. end → DateTime
   - Current range end date।

📌 true হলে day selectable; false হলে disabled।
📌 initialDateRange start/end-ও predicate অনুযায়ী selectable হতে হবে।

================================================================================
🇧🇩 4.2 DATETIME RANGE – IMPORTANT CLASS
================================================================================

DateTimeRange<T extends DateTime>({
  required T start,
  required T end,
})

1. start → T
   - Range start date/time।

2. end → T
   - Range end date/time।

3. duration → Duration
   - end.difference(start)।

📌 DateTimeRange-এর নিজস্ব isValid বা contains() method নেই।
   - Start/end validity constructor assertion দিয়ে নিশ্চিত হয়।
   - Date inclusion check করতে date >= start && date <= end compare করো।

📌 DateTimeRange<DateTime> একটি immutable value object।

================================================================================
🇧🇩 4.3 DATEPICKERENTRYMODE – ENUM
================================================================================

1. DatePickerEntryMode.calendar
   - Calendar grid; input mode-এ switch করা যায়।

2. DatePickerEntryMode.input
   - Text input; calendar mode-এ switch করা যায়।

3. DatePickerEntryMode.calendarOnly
   - শুধু calendar mode।

4. DatePickerEntryMode.inputOnly
   - শুধু input mode।

================================================================================
🇧🇩 4.4 CALENDARDELEGATE<T> – RELATED API
================================================================================

1. CalendarDelegate<DateTime>
   - Date picker calendar system behavior define করে।

2. GregorianCalendarDelegate()
   - Default Gregorian calendar।

3. dateOnly(DateTime date) → DateTime
   - Time component বাদ দিয়ে date normalize করে।

4. datesOnly(DateTimeRange<DateTime> range) → DateTimeRange<DateTime>
   - Range start/end date normalize করে।

5. now() → DateTime
   - Calendar system অনুযায়ী current date দেয়।

📌 Custom CalendarDelegate দিয়ে Nepali, Hijri, Buddhist calendar support করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. DateRangePickerDialog
   - Material date range picker dialog widget।

2. DateTimeRange<T>
   - Start/end date range model।

3. showDatePicker()
   - Single date picker function।

4. CalendarDatePicker
   - Single date calendar grid।

5. InputDateRangePickerFormField
   - Start/end text input fields with validation।

6. DatePickerEntryMode
   - Calendar/input entry mode enum।

7. CalendarDelegate<DateTime>
   - Calendar system behavior।

8. GregorianCalendarDelegate
   - Default Gregorian calendar delegate।

9. DateRangePickerThemeData
   - Date range picker appearance configuration।

10. MaterialLocalizations
    - Localized date labels/formatting।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Initial date range

showDateRangePicker(
  context: context,
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  initialDateRange: DateTimeRange(
    start: DateTime(2025, 1, 1),
    end: DateTime(2025, 1, 7),
  ),
);

📌 B. Input mode

showDateRangePicker(
  context: context,
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  initialEntryMode: DatePickerEntryMode.input,
);

📌 C. Weekdays only

showDateRangePicker(
  context: context,
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  selectableDayPredicate: (day, start, end) {
    return day.weekday >= DateTime.monday &&
        day.weekday <= DateTime.friday;
  },
);

📌 D. Custom labels

showDateRangePicker(
  context: context,
  firstDate: DateTime(2020),
  lastDate: DateTime(2030),
  fieldStartHintText: 'Start',
  fieldEndHintText: 'End',
  saveText: 'Apply',
);

📌 E. Calculate inclusive days

final days = range.duration.inDays + 1;

📌 F. Check whether a date is inside the range

final date = DateUtils.dateOnly(DateTime.now());
final isInside = !date.isBefore(range.start) && !date.isAfter(range.end);

📌 G. State restoration
   - showDateRangePicker() নিজে restoration enable করে না।
   - DateRangePickerDialog-কে Navigator.restorablePush/restorablePushNamed দিয়ে open করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIs
================================================================================

- showDateRangePicker
- DateRangePickerDialog
- DateTimeRange<DateTime>
- SelectableDayForRangePredicate
- DatePickerEntryMode
- CalendarDelegate<DateTime>
- GregorianCalendarDelegate
- InputDateRangePickerFormField
- DateRangePickerThemeData
- MaterialLocalizations
- showDatePicker

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and select a start/end date.
2. Handle null when user cancels.
3. Set an initialDateRange.
4. Change firstDate and lastDate.
5. Start in DatePickerEntryMode.input.
6. Disable weekends using selectableDayPredicate.
7. Customize start/end hint and label text.
8. Change locale and textDirection.
9. Calculate inclusive days and test contains().
10. Explain DateTimeRange versus two independent DateTime values.

================================================================================
*/
