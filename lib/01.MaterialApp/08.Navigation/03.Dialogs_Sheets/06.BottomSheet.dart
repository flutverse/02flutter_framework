import 'package:material_ui/material_ui.dart';

void main() => runApp(const BottomSheetLessonApp());

class BottomSheetLessonApp extends StatelessWidget {
  const BottomSheetLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const BottomSheetLessonPage(),
      );
}

class BottomSheetLessonPage extends StatefulWidget {
  const BottomSheetLessonPage({super.key});

  @override
  State<BottomSheetLessonPage> createState() => _BottomSheetLessonPageState();
}

class _BottomSheetLessonPageState extends State<BottomSheetLessonPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sheetController =
      BottomSheet.createAnimationController(this);
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    _sheetController.forward();
  }

  Future<void> _showSheet() async {
    setState(() => _visible = true);
    await _sheetController.forward();
  }

  @override
  void dispose() {
    _sheetController.dispose();
    super.dispose();
  }

  Future<void> _closeSheet() async {
    await _sheetController.reverse();
    if (mounted) setState(() => _visible = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('BottomSheet Widget')),
        body: Center(
          child: ElevatedButton(
            onPressed: _showSheet,
            child: const Text('Show persistent sheet'),
          ),
        ),
        bottomSheet: _visible
            ? BottomSheet(
                enableDrag: true,
                onClosing: () {
                  if (mounted) setState(() => _visible = false);
                },
                builder: (context) => SizedBox(
                  height: 150,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Persistent BottomSheet'),
                        TextButton(
                          onPressed: _closeSheet,
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : null,
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Scaffold.bottomSheet-এ BottomSheet widget রাখা হয়েছে। Drag বা Close button-এ
parent state update হয়ে sheet remove হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Scaffold.bottomSheet persistent sheet slot।
2. BottomSheet.builder content তৈরি করে।
3. enableDrag drag-to-dismiss gesture allow করে।
4. onClosing sheet closing শুরু হলে call হয়।
5. Parent state _visible false করলে sheet tree থেকে remove হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BOTTOMSHEET
================================================================================
BottomSheet হলো lower-level sheet widget। এটি নিজে modal route push করে না।
Persistent sheet-এর জন্য Scaffold.bottomSheet বা ScaffoldState.showBottomSheet;
modal sheet-এর জন্য showModalBottomSheet ব্যবহার করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
BottomSheet({
  AnimationController? animationController,
  bool enableDrag = true,
  bool? showDragHandle,
  Color? dragHandleColor,
  Size? dragHandleSize,
  BottomSheetDragStartHandler? onDragStart,
  BottomSheetDragEndHandler? onDragEnd,
  Color? backgroundColor,
  Color? shadowColor,
  double? elevation,
  ShapeBorder? shape,
  Clip? clipBehavior,
  BoxConstraints? constraints,
  required VoidCallback onClosing,
  required WidgetBuilder builder,
})

- onClosing: sheet close হতে শুরু করলে callback।
- builder: sheet content।
- enableDrag: drag dismiss allow।
- showDragHandle: drag handle দেখায়; null হলে BottomSheetThemeData/default value।
- animationController: sheet animation controller; enableDrag true অথবা showDragHandle true হলে non-null দিতে হয়।
- onDragStart/onDragEnd: drag gesture lifecycle callbacks।
- dragHandleColor/dragHandleSize: drag handle styling।
- backgroundColor/shadowColor/elevation/shape: sheet appearance।

📌 BottomSheet.createAnimationController(vsync, {AnimationStyle? sheetAnimationStyle})
   → AnimationController
   - BottomSheet-এর জন্য উপযুক্ত controller তৈরি করে; owner-কে dispose করতে হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Scaffold.bottomSheet: persistent sheet placement।
- ScaffoldState.showBottomSheet(): persistent route-based sheet।
- showModalBottomSheet(): modal sheet।
- DraggableScrollableSheet: scrollable draggable sheet।
- BottomSheetThemeData: theme styling।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- showDragHandle true করে test করো।
- shape/elevation customize করো।
- BottomSheet ও showModalBottomSheet compare করো।
- Drag-to-dismiss-এর পরে parent state update করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- BottomSheet
- Scaffold
- ScaffoldState
- BottomSheetThemeData
- DraggableScrollableSheet
- showModalBottomSheet

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Persistent BottomSheet show করো।
2. Drag করে dismiss করো।
3. Close button যোগ করো।
4. Modal ও persistent sheet compare করো।
================================================================================
*/