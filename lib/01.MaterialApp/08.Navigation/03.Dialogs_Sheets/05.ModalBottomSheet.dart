import 'package:material_ui/material_ui.dart';

void main() => runApp(const ModalBottomSheetLessonApp());

class ModalBottomSheetLessonApp extends StatelessWidget {
  const ModalBottomSheetLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const ModalBottomSheetLessonPage(),
      );
}

class ModalBottomSheetLessonPage extends StatefulWidget {
  const ModalBottomSheetLessonPage({super.key});

  @override
  State<ModalBottomSheetLessonPage> createState() =>
      _ModalBottomSheetLessonPageState();
}

class _ModalBottomSheetLessonPageState
    extends State<ModalBottomSheetLessonPage> {
  String _result = 'No selection';

  Future<void> _openSheet() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Choose an action'),
              ListTile(
                leading: const Icon(Icons.check),
                title: const Text('Select this option'),
                onTap: () => Navigator.pop(context, 'Selected'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      ),
    );

    if (!mounted || result == null) return;
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('showModalBottomSheet')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: _openSheet,
                child: const Text('Open modal sheet'),
              ),
              const SizedBox(height: 12),
              Text('Result: $_result'),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
showModalBottomSheet modal bottom sheet দেখায়। Option tap করলে String result
return করে; Cancel করলে null return হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. showModalBottomSheet<T>() modal route push করে।
2. builder sheet content তৈরি করে।
3. isScrollControlled full-height/scroll-controlled layout allow করে।
4. showDragHandle handle দেখায়।
5. Navigator.pop(context, value) result return করে।
6. await result parent page-এ ফিরে আসে।

================================================================================
🇧🇩 3. LEARNING API FOCUSED EXPLANATION – SHOWMODALBOTTOMSHEET
================================================================================
Modal bottom sheet current page-এর উপর modal surface দেখায়। User sheet dismiss
না করা পর্যন্ত background route-এর সঙ্গে interaction block থাকে। Action menu,
filter, form ও quick settings-এ ব্যবহার হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
showModalBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  String? barrierLabel,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  Color? barrierColor,
  bool isScrollControlled = false,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool? showDragHandle,
  double scrollControlDisabledMaxHeightRatio = _kDefaultScrollControlDisabledMaxHeightRatio,
  RouteSettings? routeSettings,
  AnimationController? transitionAnimationController,
  Offset? anchorPoint,
  bool useSafeArea = false,
  AnimationStyle? sheetAnimationStyle,
  bool? requestFocus,
}) → Future<T?>

- builder: sheet content।
- isScrollControlled: scroll/height control।
- isDismissible: barrier tap dismiss allow।
- enableDrag: swipe dismiss allow।
- showDragHandle: drag handle দেখায়; null হলে theme/default behavior।
- scrollControlDisabledMaxHeightRatio: isScrollControlled false হলে maximum height ratio।
- useRootNavigator: root Navigator ব্যবহার।
- useSafeArea: top/left/right safe area respect করবে কি না।
- transitionAnimationController: custom animation controller; caller dispose করবে।
- anchorPoint: display feature/sub-screen selection।
- sheetAnimationStyle: sheet animation duration/curve configure করে।
- requestFocus: sheet show হলে focus request করবে কি না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- BottomSheet: lower-level sheet widget।
- Scaffold.bottomSheet: persistent sheet।
- showBottomSheet(): persistent bottom sheet route।
- DraggableScrollableSheet: draggable scrollable surface।
- Navigator.pop<T>(): sheet result return।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- isDismissible false করে test করো।
- enableDrag false করে compare করো।
- isScrollControlled true রেখে TextField form দেখাও।
- shape ও backgroundColor customize করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- showModalBottomSheet<T>
- BottomSheet
- Scaffold
- DraggableScrollableSheet
- Navigator
- RouteSettings

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Modal sheet open করো।
2. ListTile দিয়ে result return করো।
3. Cancel action যোগ করো।
4. DraggableScrollableSheet ব্যবহার করো।
================================================================================
*/