// File: 03.InkResponse.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.InkResponse Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Material(
          child: InkResponse(
            onTap: () => debugPrint('InkResponse tapped'),
            containedInkWell: true,
            child: const Padding(
              padding: EdgeInsets.all(28),
              child: Text('Ink response'),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- InkResponse widget-এর মূল কাজ: Material ink reaction তৈরি করে; InkWell-এর তুলনায় এর shape ও containment behavior বেশি কাস্টমাইজযোগ্য।
- উদাহরণে callback ব্যবহার করে interaction-এর ফল debug console-এ দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INKRESPONSE
================================================================================
Material ink reaction তৈরি করে; InkWell-এর তুলনায় এর shape ও containment behavior বেশি কাস্টমাইজযোগ্য।

মনে রাখুন:
- InkResponse নিজে layout-এর আকার নির্ধারণ করে না; child ও parent constraints অনুযায়ী layout হয়।
- Ink effect-এর ক্ষেত্রে Material ancestor গুরুত্বপূর্ণ।
- Raw pointer event এবং semantic gesture callback আলাদা স্তরের interaction API।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
InkResponse({Key? key, Widget? child, GestureTapCallback? onTap, GestureTapCallback? onDoubleTap, GestureLongPressCallback? onLongPress, GestureTapDownCallback? onTapDown, GestureTapUpCallback? onTapUp, GestureTapCancelCallback? onTapCancel, ValueChanged<bool>? onHover, ValueChanged<bool>? onFocusChange, bool containedInkWell = false, bool highlightShape = BoxShape.circle, double? radius, BorderRadius? borderRadius, ShapeBorder? customBorder, Color? focusColor, Color? hoverColor, Color? highlightColor, Color? splashColor, InteractiveInkFeatureFactory? splashFactory, bool enableFeedback = true, bool excludeFromSemantics = false, FocusNode? focusNode, bool autofocus = false, WidgetStatesController? statesController, ...})

প্রধান parameter:
- containedInkWell: ink reaction child-এর bounds-এর মধ্যে সীমাবদ্ধ রাখে।
- highlightShape: highlight-এর shape; circle বা rectangle।
- radius/borderRadius/customBorder: ink reaction-এর আকার/সীমানা।
- onTap/onLongPress: interaction callback।
- focusColor/hoverColor/highlightColor/splashColor: state-ভিত্তিক ink color।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Material: ink feature আঁকার surface।
- GestureDetector: উচ্চস্তরের gesture recognition।
- PointerEvent: pointer event-এর base type।
- HitTestBehavior: pointer hit-test policy।
- WidgetStatesController: widget interaction state controller।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Callback-এ পাওয়া event/details-এর property print করে দেখুন।
2. Mouse, touch ও stylus input-এর পার্থক্য পরীক্ষা করুন।
3. Nested interaction-এর ক্ষেত্রে hit testing ও gesture resolution পর্যবেক্ষণ করুন।
4. Material ancestor সরিয়ে/যোগ করে ink effect তুলনা করুন (যেখানে প্রযোজ্য)।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- InkResponse
- Material
- GestureDetector
- PointerEvent
- HitTestBehavior
- WidgetStatesController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example callback-এ event-এর আরও তথ্য দেখান।
2. Mouse ও touch input দিয়ে পরীক্ষা করুন।
3. Parent/child nesting বদলে hit-test ফলাফল পর্যবেক্ষণ করুন।
4. বাস্তব UI-তে একটি accessible interaction তৈরি করুন।

================================================================================
*/
