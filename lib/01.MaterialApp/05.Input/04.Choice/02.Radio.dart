import 'package:material_ui/material_ui.dart';

enum StudyLevel { diploma, bachelor, master }

void main() => runApp(const RadioPracticeApp());

class RadioPracticeApp extends StatelessWidget {
  const RadioPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: RadioPracticePage(),
    );
  }
}

class RadioPracticePage extends StatefulWidget {
  const RadioPracticePage({super.key});

  @override
  State<RadioPracticePage> createState() => _RadioPracticePageState();
}

class _RadioPracticePageState extends State<RadioPracticePage> {
  StudyLevel? _selectedLevel = StudyLevel.diploma;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Radio Practice')),
      body: RadioGroup<StudyLevel>(
        groupValue: _selectedLevel,
        onChanged: (value) => setState(() => _selectedLevel = value),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            ListTile(
              title: Text('Diploma'),
              leading: Radio<StudyLevel>(value: StudyLevel.diploma),
            ),
            ListTile(
              title: Text('Bachelor'),
              leading: Radio<StudyLevel>(value: StudyLevel.bachelor),
            ),
            ListTile(
              title: Text('Master'),
              leading: Radio<StudyLevel>(value: StudyLevel.master),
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

1. StudyLevel enum radio option values type-safe করে।
2. RadioGroup<StudyLevel> পুরো radio group-এর selected value manage করে।
3. groupValue current selected enum value।
4. onChanged selection change হলে new value দেয়।
5. Radio<StudyLevel>.value প্রতিটি option-এর unique value।
6. Matching Radio.value selected indicator দেখায়।
7. setState() নতুন groupValue দিয়ে subtree rebuild করে।
8. RadioGroup keyboard arrow/space navigation ও radio-group semantics provide করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – RADIO
================================================================================

📌 Radio কী?
   - Material Design single-choice selection control।
   - একই RadioGroup-এর মধ্যে একটিমাত্র option selected থাকে।
   - Radio<T> generic value type ব্যবহার করে।
   - একটি Material ancestor প্রয়োজন।

📌 Important behavior:
   1. value required।
   2. RadioGroup<T> ancestor groupValue ও onChanged manage করে।
   3. Radio.value == RadioGroup.groupValue হলে selected।
   4. Radio.groupValue ও Radio.onChanged deprecated after Flutter 3.32.0-0.0.pre।
   5. নতুন code-এ RadioGroup ancestor ব্যবহার করো।
   6. RadioGroup keyboard arrow/space navigation ও semantics provide করে।
   7. toggleable true হলে selected radio আবার select করলে group onChanged(null) হতে পারে।
   8. enabled false হলে radio interaction disabled।
   9. Radio.adaptive iOS/macOS-এ CupertinoRadio render করতে পারে।
   10. RadioGroup-এর মধ্যে একই T type-এর radios এক group হিসেবে কাজ করে।

📌 শেখার লক্ষ্য:
   - RadioGroup দিয়ে single selection manage করা।
   - Generic enum value ব্যবহার করা।
   - toggleable/enabled behavior বোঝা।
   - Keyboard navigation ও adaptive radio বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RADIO<T>
================================================================================

📌 Constructor:

Radio<T>({
  Key? key,
  required T value,
  @Deprecated('Use RadioGroup ancestor instead.') T? groupValue,
  @Deprecated('Use RadioGroup.onChanged instead.')
  ValueChanged<T?>? onChanged,
  MouseCursor? mouseCursor,
  bool toggleable = false,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
  bool? enabled,
  RadioGroupRegistry<T>? groupRegistry,
  WidgetStateProperty<Color?>? backgroundColor,
  BorderSide? side,
  WidgetStateProperty<double?>? innerRadius,
})

1. value → T
   - Required।
   - এই radio option-এর unique value।

2. groupValue → T?
   - Deprecated।
   - New API-তে RadioGroup.groupValue ব্যবহার করো।

3. onChanged → ValueChanged<T?>?
   - Deprecated।
   - New API-তে RadioGroup.onChanged ব্যবহার করো।

4. mouseCursor → MouseCursor?
   - Pointer cursor।

5. toggleable → bool
   - Default false।
   - Selected radio আবার tap করলে deselect/null selection allow করে।

6. activeColor → Color?
   - Selected radio color।

7. fillColor → WidgetStateProperty<Color?>?
   - Widget state অনুযায়ী radio fill color।

8. focusColor → Color?
   - Focus state color।

9. hoverColor → Color?
   - Hover state color।

10. overlayColor → WidgetStateProperty<Color?>?
    - Focus/hover/pressed overlay color।

11. splashRadius → double?
    - Splash radius।

12. materialTapTargetSize → MaterialTapTargetSize?
    - Interaction target sizing।

13. visualDensity → VisualDensity?
    - Compact/comfortable layout density।

14. focusNode → FocusNode?
    - Keyboard focus control।

15. autofocus → bool
    - Default false।

16. enabled → bool?
    - Explicit interaction enable/disable।

17. groupRegistry → RadioGroupRegistry<T>?
    - RadioGroup registry override।

18. backgroundColor → WidgetStateProperty<Color?>?
    - State-based background color।

19. side → BorderSide?
    - Radio outline side।

20. innerRadius → WidgetStateProperty<double?>?
    - State-based inner circle radius।

================================================================================
🇧🇩 4.1 RADIO.ADAPTIVE – NAMED CONSTRUCTOR
================================================================================

Radio<T>.adaptive({
  Key? key,
  required T value,
  @Deprecated('Use RadioGroup ancestor instead.') T? groupValue,
  @Deprecated('Use RadioGroup.onChanged instead.')
  ValueChanged<T?>? onChanged,
  MouseCursor? mouseCursor,
  bool toggleable = false,
  Color? activeColor,
  WidgetStateProperty<Color?>? fillColor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  MaterialTapTargetSize? materialTapTargetSize,
  VisualDensity? visualDensity,
  FocusNode? focusNode,
  bool autofocus = false,
  bool useCupertinoCheckmarkStyle = false,
  bool? enabled,
  RadioGroupRegistry<T>? groupRegistry,
  WidgetStateProperty<Color?>? backgroundColor,
  BorderSide? side,
  WidgetStateProperty<double?>? innerRadius,
})

📌 Behavior:
   - ThemeData.platform অনুযায়ী adaptive widget তৈরি করে।
   - iOS/macOS-এ CupertinoRadio style render করতে পারে।
   - useCupertinoCheckmarkStyle Cupertino appearance customize করে।
   - কিছু Material-specific parameters CupertinoRadio-তে ignored হতে পারে।

================================================================================
🇧🇩 4.2 RADIOGROUP<T> – GROUP API
================================================================================

📌 Constructor:

RadioGroup<T>({
  Key? key,
  T? groupValue,
  required ValueChanged<T?> onChanged,
  required Widget child,
})

1. groupValue → T?
   - Current selected option value।

2. onChanged → ValueChanged<T?>
   - Radio selection change callback।
   - toggleable radio selected অবস্থায় আবার tap হলে null হতে পারে।

3. child → Widget
   - Radio widgets-এর subtree।

📌 Static method:

RadioGroup.maybeOf<T>(BuildContext context) → RadioGroupRegistry<T>?
   - Nearest RadioGroup registry return করে; না থাকলে null।

================================================================================
🇧🇩 4.3 RADIOGROUPREGISTRY<T> – IMPORTANT MEMBERS
================================================================================

1. groupValue → T?
   - Current selected value।

2. onChanged → ValueChanged<T?>
   - Selection callback।

3. registerClient(RadioClient<T> radio) → void
   - Radio client registry-তে register করে।

4. unregisterClient(RadioClient<T> radio) → void
   - Radio client unregister করে।

📌 RadioGroupRegistry সাধারণত RadioGroup নিজে manage করে; manually registry manage করা
   advanced use case ছাড়া প্রয়োজন হয় না।

================================================================================
🇧🇩 4.4 RADIO – IMPORTANT PROPERTIES
================================================================================

1. value → T
2. groupValue → T? (deprecated)
3. onChanged → ValueChanged<T?>? (deprecated)
4. toggleable → bool
5. activeColor → Color?
6. fillColor → WidgetStateProperty<Color?>?
7. focusColor → Color?
8. hoverColor → Color?
9. overlayColor → WidgetStateProperty<Color?>?
10. enabled → bool?
11. backgroundColor → WidgetStateProperty<Color?>?
12. side → BorderSide?
13. innerRadius → WidgetStateProperty<double?>?
14. focusNode → FocusNode?
15. autofocus → bool

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RadioGroup<T>
   - Related Radio widgets group করে; selected value manage করে।

2. RadioListTile<T>
   - Radio ও ListTile combined widget; groupValue/onChanged properties deprecated।

3. Radio.adaptive
   - Platform-adaptive radio constructor।

4. RadioGroupRegistry<T>
   - Radio group registration/selection interface।

5. RadioClient<T>
   - RadioGroup registry-এর client interface।

6. RadioThemeData
   - Radio widget visual defaults।

7. RawRadio<T>
   - Lower-level radio selection behavior।

8. CupertinoRadio<T>
   - Cupertino-style radio widget।

9. ListTile
   - Radio-এর পাশে label/content layout।

10. Material
    - Radio-এর required Material ancestor।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. RadioGroup with enum

RadioGroup<StudyLevel>(
  groupValue: selected,
  onChanged: (value) => setState(() => selected = value),
  child: Column(
    children: const [
      Radio<StudyLevel>(value: StudyLevel.diploma),
      Radio<StudyLevel>(value: StudyLevel.bachelor),
    ],
  ),
);

📌 B. Disable an option

Radio<StudyLevel>(
  value: StudyLevel.master,
  enabled: false,
);

📌 C. Toggleable selection

RadioGroup<StudyLevel>(
  groupValue: selected,
  onChanged: (value) => setState(() => selected = value),
  child: const Radio<StudyLevel>(
    value: StudyLevel.diploma,
    toggleable: true,
  ),
);

📌 D. Adaptive radio

Radio<StudyLevel>.adaptive(
  value: StudyLevel.diploma,
);

📌 E. Deprecated migration

// Old API (deprecated):
Radio<int>(
  value: 1,
  // groupValue: selected,
  // onChanged: (value) => setState(() => selected = value),
);

// New API:
RadioGroup<int>(
  groupValue: selected,
  onChanged: (value) => setState(() => selected = value),
  child: const Radio<int>(value: 1),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Radio<T>
- RadioGroup<T>
- RadioGroupRegistry<T>
- RadioClient<T>
- RadioListTile<T>
- RawRadio<T>
- CupertinoRadio<T>
- RadioThemeData
- ListTile
- Material
- WidgetStateProperty

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change selected study level.
2. Use a String radio group.
3. Use enum values for radio options.
4. Disable one radio with enabled false.
5. Set toggleable true and deselect the selected option.
6. Customize fillColor with WidgetStateProperty.
7. Change side and innerRadius.
8. Compare Radio and Radio.adaptive.
9. Add keyboard navigation test using arrow keys.
10. Migrate an old groupValue/onChanged example to RadioGroup.

================================================================================
*/
