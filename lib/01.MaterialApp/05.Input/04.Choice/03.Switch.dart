import 'package:material_ui/material_ui.dart';

void main() => runApp(const SwitchPracticeApp());

class SwitchPracticeApp extends StatelessWidget {
  const SwitchPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: SwitchPracticePage(),
    );
  }
}

class SwitchPracticePage extends StatefulWidget {
  const SwitchPracticePage({super.key});

  @override
  State<SwitchPracticePage> createState() => _SwitchPracticePageState();
}

class _SwitchPracticePageState extends State<SwitchPracticePage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Switch Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Switch(
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() => _notificationsEnabled = value);
              },
              thumbIcon: WidgetStateProperty.resolveWith<Icon?>((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Icon(Icons.check);
                }
                return const Icon(Icons.close);
              }),
              activeThumbColor: Colors.teal,
              activeTrackColor: Colors.teal.shade100,
            ),
            const SizedBox(height: 12),
            Text(
              _notificationsEnabled
                  ? 'Notifications enabled'
                  : 'Notifications disabled',
            ),
            const SizedBox(height: 24),
            SwitchListTile(
              title: const Text('Location service'),
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() => _notificationsEnabled = value);
              },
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

1. Switch-এর value current on/off state নির্ধারণ করে।
2. onChanged user toggle করলে নতুন bool value দেয়।
3. Parent StatefulWidget setState() দিয়ে value update করে।
4. thumbIcon WidgetStateProperty selected/unselected state অনুযায়ী icon দেয়।
5. activeThumbColor selected thumb color।
6. activeTrackColor selected track color।
7. SwitchListTile একই switch behavior-এর সঙ্গে title/subtitle layout দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SWITCH
================================================================================

📌 Switch কী?
   - Material Design binary on/off selection control।
   - এটি StatelessWidget; নিজে state store করে না।
   - Parent widget value manage করে এবং onChanged-এর পরে rebuild করে।

📌 Important behavior:
   1. value required।
   2. onChanged required parameter; null হলে switch disabled।
   3. onChanged নতুন bool value দেয়।
   4. Parent setState()/state management দিয়ে value update করে।
   5. Material ancestor প্রয়োজন।
   6. thumbColor/trackColor/trackOutlineColor WidgetStateProperty দিয়ে state-aware style করা যায়।
   7. thumbIcon Material 3-এ thumb-এর ভিতরে icon দেখায়।
   8. activeColor deprecated after Flutter 3.31.0-2.0.pre; activeThumbColor ব্যবহার করো।
   9. Switch.adaptive iOS/macOS-এ CupertinoSwitch render করতে পারে।
   10. SwitchListTile label ও switch-কে এক interaction surface-এ group করে।

📌 শেখার লক্ষ্য:
   - Controlled boolean input বোঝা।
   - value/onChanged state flow বোঝা।
   - WidgetStateProperty দিয়ে switch style করা।
   - Switch ও SwitchListTile-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SWITCH
================================================================================

📌 Constructor:

Switch({
  Key? key,
  required bool value,
  required ValueChanged<bool>? onChanged,
  @Deprecated('Use activeThumbColor instead.') Color? activeColor,
  Color? activeThumbColor,
  Color? activeTrackColor,
  Color? inactiveThumbColor,
  Color? inactiveTrackColor,
  ImageProvider<Object>? activeThumbImage,
  ImageErrorListener? onActiveThumbImageError,
  ImageProvider<Object>? inactiveThumbImage,
  ImageErrorListener? onInactiveThumbImageError,
  WidgetStateProperty<Color?>? thumbColor,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackOutlineColor,
  WidgetStateProperty<double?>? trackOutlineWidth,
  WidgetStateProperty<Icon?>? thumbIcon,
  MaterialTapTargetSize? materialTapTargetSize,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  MouseCursor? mouseCursor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  FocusNode? focusNode,
  ValueChanged<bool>? onFocusChange,
  bool autofocus = false,
  EdgeInsetsGeometry? padding,
})

1. value → bool
   - Required; true হলে on, false হলে off।

2. onChanged → ValueChanged<bool>?
   - Required parameter; null হলে disabled।

3. activeColor → Color?
   - Deprecated; activeThumbColor ব্যবহার করো।

4. activeThumbColor → Color?
   - Selected thumb color।

5. activeTrackColor → Color?
   - Selected track color।

6. inactiveThumbColor → Color?
   - Unselected thumb color।

7. inactiveTrackColor → Color?
   - Unselected track color।

8. activeThumbImage → ImageProvider<Object>?
   - Selected thumb image।

9. onActiveThumbImageError → ImageErrorListener?
   - Active image load error callback।

10. inactiveThumbImage → ImageProvider<Object>?
    - Unselected thumb image।

11. onInactiveThumbImageError → ImageErrorListener?
    - Inactive image load error callback।

12. thumbColor → WidgetStateProperty<Color?>?
    - State-based thumb color।

13. trackColor → WidgetStateProperty<Color?>?
    - State-based track color।

14. trackOutlineColor → WidgetStateProperty<Color?>?
    - State-based track outline color।

15. trackOutlineWidth → WidgetStateProperty<double?>?
    - State-based track outline width।

16. thumbIcon → WidgetStateProperty<Icon?>?
    - State-based thumb icon।

17. materialTapTargetSize → MaterialTapTargetSize?
    - Minimum interaction target size।

18. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

19. mouseCursor → MouseCursor?
    - Pointer cursor।

20. focusColor/hoverColor
    - Focus/hover Material colors।

21. overlayColor → WidgetStateProperty<Color?>?
    - Focus/hover/pressed overlay color।

22. splashRadius → double?
    - Ink splash radius।

23. focusNode → FocusNode?
    - Keyboard focus node।

24. onFocusChange → ValueChanged<bool>?
    - Focus state callback।

25. autofocus → bool
    - Default false।

26. padding → EdgeInsetsGeometry?
    - Switch bounds-এর ভিতরের padding।

================================================================================
🇧🇩 4.1 SWITCH.ADAPTIVE – NAMED CONSTRUCTOR
================================================================================

Switch.adaptive({
  Key? key,
  required bool value,
  required ValueChanged<bool>? onChanged,
  @Deprecated('Use activeThumbColor or activeTrackColor instead.')
  Color? activeColor,
  Color? activeThumbColor,
  Color? activeTrackColor,
  Color? inactiveThumbColor,
  Color? inactiveTrackColor,
  ImageProvider<Object>? activeThumbImage,
  ImageErrorListener? onActiveThumbImageError,
  ImageProvider<Object>? inactiveThumbImage,
  ImageErrorListener? onInactiveThumbImageError,
  MaterialTapTargetSize? materialTapTargetSize,
  WidgetStateProperty<Color?>? thumbColor,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackOutlineColor,
  WidgetStateProperty<double?>? trackOutlineWidth,
  WidgetStateProperty<Icon?>? thumbIcon,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  MouseCursor? mouseCursor,
  Color? focusColor,
  Color? hoverColor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  FocusNode? focusNode,
  ValueChanged<bool>? onFocusChange,
  bool autofocus = false,
  EdgeInsetsGeometry? padding,
  bool? applyCupertinoTheme,
})

📌 iOS/macOS target platform-এ CupertinoSwitch তৈরি করতে পারে।
📌 applyCupertinoTheme ambient CupertinoThemeData apply করবে কি না নির্ধারণ করে।

================================================================================
🇧🇩 4.2 SWITCH – IMPORTANT PROPERTIES
================================================================================

1. value → bool
2. onChanged → ValueChanged<bool>?
3. activeThumbColor → Color?
4. activeTrackColor → Color?
5. inactiveThumbColor → Color?
6. inactiveTrackColor → Color?
7. thumbColor → WidgetStateProperty<Color?>?
8. trackColor → WidgetStateProperty<Color?>?
9. trackOutlineColor → WidgetStateProperty<Color?>?
10. trackOutlineWidth → WidgetStateProperty<double?>?
11. thumbIcon → WidgetStateProperty<Icon?>?
12. enabled state → onChanged != null
13. focusNode → FocusNode?
14. autofocus → bool
15. padding → EdgeInsetsGeometry?

================================================================================
🇧🇩 4.3 SWITCHTHEMEDATA – THEME CONFIGURATION
================================================================================

SwitchThemeData({
  WidgetStateProperty<Color?>? thumbColor,
  WidgetStateProperty<Color?>? trackColor,
  WidgetStateProperty<Color?>? trackOutlineColor,
  WidgetStateProperty<double?>? trackOutlineWidth,
  MaterialTapTargetSize? materialTapTargetSize,
  WidgetStateProperty<MouseCursor?>? mouseCursor,
  WidgetStateProperty<Color?>? overlayColor,
  double? splashRadius,
  WidgetStateProperty<Icon?>? thumbIcon,
  EdgeInsetsGeometry? padding,
})

📌 Methods:
1. copyWith({...}) → SwitchThemeData
2. SwitchThemeData.lerp(SwitchThemeData? a, SwitchThemeData? b, double t)
3. debugFillProperties(...)
4. toString()

📌 ThemeData.switchTheme property-তে SwitchThemeData assign করা হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SwitchListTile
   - Switch ও ListTile combined widget।

2. Switch.adaptive
   - Platform-adaptive constructor।

3. SwitchTheme
   - Local inherited switch theme provider।

4. SwitchThemeData
   - Switch style configuration।

5. ThemeData
   - App-wide switchTheme রাখে।

6. WidgetState
   - selected/disabled/focused/hovered states।

7. WidgetStateProperty
   - State অনুযায়ী color/icon resolve করে।

8. FocusNode
   - Keyboard focus control করে।

9. CupertinoSwitch
   - iOS-style switch widget।

10. Material
    - Switch-এর required ancestor।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic controlled switch

Switch(
  value: enabled,
  onChanged: (value) => setState(() => enabled = value),
);

📌 B. Disabled switch

Switch(
  value: true,
  onChanged: null,
);

📌 C. State-based thumb color

Switch(
  value: enabled,
  onChanged: onChanged,
  thumbColor: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.disabled)) return Colors.grey;
    if (states.contains(WidgetState.selected)) return Colors.teal;
    return Colors.white;
  }),
);

📌 D. Thumb icon

Switch(
  value: enabled,
  onChanged: onChanged,
  thumbIcon: WidgetStateProperty.resolveWith((states) {
    return states.contains(WidgetState.selected)
        ? const Icon(Icons.check)
        : const Icon(Icons.close);
  }),
);

📌 E. SwitchListTile

SwitchListTile(
  title: const Text('Notifications'),
  value: enabled,
  onChanged: (value) => setState(() => enabled = value),
);

📌 F. Adaptive switch

Switch.adaptive(
  value: enabled,
  onChanged: (value) => setState(() => enabled = value),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Switch
- Switch.adaptive
- SwitchListTile
- SwitchTheme
- SwitchThemeData
- WidgetState
- WidgetStateProperty
- FocusNode
- CupertinoSwitch
- Material
- ThemeData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and toggle the switch.
2. Set onChanged null and observe disabled state.
3. Change activeThumbColor and activeTrackColor.
4. Customize thumbColor using WidgetStateProperty.
5. Add check/close icons with thumbIcon.
6. Customize trackOutlineColor and trackOutlineWidth.
7. Add a SwitchListTile.
8. Compare Switch and Switch.adaptive.
9. Configure ThemeData.switchTheme.
10. Explain why Switch state must be managed by its parent.

================================================================================
*/
