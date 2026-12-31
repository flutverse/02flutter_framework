import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const InteractiveViewerPracticeApp());

class InteractiveViewerPracticeApp extends StatelessWidget {
  const InteractiveViewerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: InteractiveViewerPracticePage(),
    );
  }
}

class InteractiveViewerPracticePage extends StatefulWidget {
  const InteractiveViewerPracticePage({super.key});

  @override
  State<InteractiveViewerPracticePage> createState() =>
      _InteractiveViewerPracticePageState();
}

class _InteractiveViewerPracticePageState
    extends State<InteractiveViewerPracticePage> {
  final TransformationController _transformationController =
      TransformationController();

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InteractiveViewer Practice')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: InteractiveViewer(
                transformationController: _transformationController,
                constrained: false,
                boundaryMargin: const EdgeInsets.all(100),
                minScale: 0.5,
                maxScale: 4,
                panAxis: PanAxis.free,
                child: SizedBox(
                  width: 600,
                  height: 600,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      36,
                      (index) => SizedBox(
                        width: 90,
                        height: 90,
                        child: ColoredBox(
                          color: [Colors.teal.shade100, Colors.teal.shade300, Colors.teal.shade500, Colors.teal.shade700][index % 4],
                          child: Center(
                            child: Text(
                              '$index',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    _transformationController.value = Matrix4.identity();
                  },
                  child: const Text('Reset'),
                ),
                ElevatedButton(
                  onPressed: () {
                    _transformationController.value =
                        Matrix4.diagonal3Values(1.5, 1.5, 1);
                  },
                  child: const Text('Zoom 1.5x'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. InteractiveViewerPracticePage একটি StatefulWidget।
2. TransformationController child-এর current transformation matrix ধরে রাখে।
3. constrained: false child-কে viewport-এর চেয়ে বড় size নিতে দেয়।
4. boundaryMargin: EdgeInsets.all(100) child boundary-এর বাইরে অতিরিক্ত pan space দেয়।
5. minScale ও maxScale zoom range নির্ধারণ করে।
6. panAxis: PanAxis.free সব direction-এ pan করতে দেয়।
7. Reset button Matrix4.identity() দিয়ে transformation reset করে।
8. Zoom button Matrix4.diagonal3Values() দিয়ে scale matrix set করে।
9. dispose() method-এ TransformationController dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INTERACTIVEVIEWER
================================================================================

📌 InteractiveViewer-এর কাজ:
   - Child widget-কে pan ও zoom interaction করতে দেয়।
   - Touch pinch, mouse wheel এবং trackpad interaction support করে।
   - Map, diagram, large canvas, floor plan ও image viewer-এর জন্য উপযোগী।

📌 Widget type:
   - InteractiveViewer একটি StatefulWidget।
   - Child transformation internally পরিচালনা করে; external control-এর জন্য
     TransformationController ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child constructor-এ child required।
   2. builder constructor child on demand তৈরি করে।
   3. panEnabled default true।
   4. scaleEnabled default true।
   5. panAxis default PanAxis.free।
   6. minScale default 0.8।
   7. maxScale default 2.5।
   8. boundaryMargin default EdgeInsets.zero।
   9. constrained default true; builder constructor-এ false।
   10. clipBehavior default Clip.hardEdge।
   11. scaleFactor mouse/pointer scroll scaling-এর sensitivity নিয়ন্ত্রণ করে; pinch zoom নয়।
   12. trackpadScrollCausesScale default false।
   13. transformationController optional; নিজে তৈরি করলে dispose করতে হবে।

📌 Clipping ও gesture:
   - clipBehavior: Clip.none হলে child viewport-এর বাইরে paint হতে পারে।
   - কিন্তু InteractiveViewer-এর original viewport-এর বাইরে gesture receive হয় না।
   - তাই Clip.none ব্যবহার করলে InteractiveViewer-এর size intended interactive area
     অনুযায়ী নির্ধারণ করো।

📌 Constraints:
   - constrained true হলে child parent-এর normal constraints পায়।
   - constrained false হলে child unconstrained layout পায়; বড় canvas-এর জন্য উপযোগী।
   - বড় child-কে viewport-এ pan করে দেখাতে constrained false ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - Pan ও zoom interaction তৈরি করা।
   - Boundary ও scale limit নিয়ন্ত্রণ করা।
   - TransformationController দিয়ে matrix read/update করা।
   - InteractiveViewer.builder-এর lazy viewport pattern বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INTERACTIVEVIEWER
================================================================================

InteractiveViewer({
  Key? key,
  Clip clipBehavior = Clip.hardEdge,
  PanAxis panAxis = PanAxis.free,
  EdgeInsets boundaryMargin = EdgeInsets.zero,
  bool constrained = true,
  double maxScale = 2.5,
  double minScale = 0.8,
  double interactionEndFrictionCoefficient = 0.0000135,
  GestureScaleEndCallback? onInteractionEnd,
  GestureScaleStartCallback? onInteractionStart,
  GestureScaleUpdateCallback? onInteractionUpdate,
  bool panEnabled = true,
  bool scaleEnabled = true,
  double scaleFactor = kDefaultMouseScrollToScaleFactor,
  TransformationController? transformationController,
  Alignment? alignment,
  bool trackpadScrollCausesScale = false,
  required Widget child,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. clipBehavior → Clip
   - Default Clip.hardEdge।
   - Child viewport bounds-এর বাইরে paint হলে clipping behavior নির্ধারণ করে।

3. panAxis → PanAxis
   - Default PanAxis.free।
   - Pan কোন axis-এ অনুমোদিত তা নির্ধারণ করে।

4. boundaryMargin → EdgeInsets
   - Default EdgeInsets.zero।
   - Child-এর visible boundary-এর বাইরে pan margin নির্ধারণ করে।
   - সব side finite অথবা সব side infinite হতে হবে; mixed infinite/finite নয়।

5. constrained → bool
   - Default true।
   - Child normal parent constraints পাবে কি না।
   - false হলে child unconstrained layout পায়।

6. maxScale → double
   - Default 2.5।
   - Maximum zoom scale।
   - minScale-এর সমান বা বড় হতে হবে।

7. minScale → double
   - Default 0.8।
   - Minimum zoom scale।
   - Finite এবং zero-এর চেয়ে বড় হতে হবে।

8. interactionEndFrictionCoefficient → double
   - Default framework drag coefficient।
   - Gesture শেষ হওয়ার পর pan deceleration নিয়ন্ত্রণ করে।
   - Positive value হতে হবে।

9. onInteractionEnd → GestureScaleEndCallback?
   - Pan/scale gesture শেষ হলে callback।

10. onInteractionStart → GestureScaleStartCallback?
    - Pan/scale gesture শুরু হলে callback।

11. onInteractionUpdate → GestureScaleUpdateCallback?
    - Pan/scale gesture update হলে callback।

12. panEnabled → bool
    - Default true।
    - User panning enable/disable করে।

13. scaleEnabled → bool
    - Default true।
    - User scaling enable/disable করে।

14. scaleFactor → double
    - Default kDefaultMouseScrollToScaleFactor।
    - Mouse/pointer scroll থেকে scaling sensitivity নির্ধারণ করে।
    - Pinch zoom-এর sensitivity নিয়ন্ত্রণ করে না।

15. transformationController → TransformationController?
    - Child transformation matrix externally read/update করতে দেয়।

16. alignment → Alignment?
    - Transformation-এর সময় child origin-এর alignment নির্ধারণ করে।

17. trackpadScrollCausesScale → bool
    - Default false।
    - Trackpad scroll pan-এর বদলে scale করবে কি না।

18. child → Widget
    - Required।
    - Pan/zoom হবে এমন widget।

================================================================================
🇧🇩 4.1 INTERACTIVEVIEWER.BUILDER – CONSTRUCTOR
================================================================================

InteractiveViewer.builder({
  Key? key,
  Clip clipBehavior = Clip.hardEdge,
  PanAxis panAxis = PanAxis.free,
  EdgeInsets boundaryMargin = EdgeInsets.zero,
  double maxScale = 2.5,
  double minScale = 0.8,
  double interactionEndFrictionCoefficient = 0.0000135,
  GestureScaleEndCallback? onInteractionEnd,
  GestureScaleStartCallback? onInteractionStart,
  GestureScaleUpdateCallback? onInteractionUpdate,
  bool panEnabled = true,
  bool scaleEnabled = true,
  double scaleFactor = 200.0,
  TransformationController? transformationController,
  Alignment? alignment,
  bool trackpadScrollCausesScale = false,
  required InteractiveViewerWidgetBuilder builder,
})

📌 পার্থক্য:
   - child parameter নেই; builder required।
   - constrained property নেই; internally false।
   - viewport transformation অনুযায়ী child content on demand তৈরি করা যায়।

📌 InteractiveViewerWidgetBuilder:

Widget Function(
  BuildContext context,
  Quad viewport,
)

   - context: Current build context।
   - viewport: Current visible viewport-এর child-coordinate Quad।
   - Visible viewport অনুযায়ী প্রয়োজনীয় content build করতে ব্যবহার হয়।

================================================================================
🇧🇩 4.2 PANAXIS – ENUM VALUES
================================================================================

1. PanAxis.free
   - Horizontal ও vertical—দুই direction-এ freely pan করা যায়।

2. PanAxis.horizontal
   - শুধু horizontal pan।

3. PanAxis.vertical
   - শুধু vertical pan।

4. PanAxis.aligned
   - Horizontal অথবা vertical axis-এ pan করা যায়; diagonal pan নয়।

================================================================================
🇧🇩 4.3 TRANSFORMATIONCONTROLLER – PROPERTIES AND METHODS
================================================================================

TransformationController extends ValueNotifier<Matrix4>।

📌 Constructor:

TransformationController([Matrix4? value])

1. value → Matrix4
   - Current transformation matrix।
   - Read/set করে child transformation নিয়ন্ত্রণ করা যায়।

📌 Method:

1. toScene(Offset viewportPoint) → Offset
   - Viewport coordinate-এর point-কে transformed child scene coordinate-এ convert করে।

2. dispose() → void
   - Controller resource release করে।

📌 Inherited ValueNotifier API:
   - addListener()
   - removeListener()
   - notifyListeners()
   - value

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TransformationController
   - Child transformation matrix control করে।

2. Matrix4
   - Translation, rotation ও scale transformation ধারণ করে।

3. PanAxis
   - Pan direction restriction নির্ধারণ করে।

4. GestureScaleStartDetails
   - Interaction শুরু হওয়ার details দেয়।

5. GestureScaleUpdateDetails
   - Scale/pan update details দেয়।

6. GestureScaleEndDetails
   - Interaction শেষ হওয়ার details দেয়।

7. InteractiveViewer.builder
   - Visible viewport অনুযায়ী child content build করে।

8. Clip
   - Child clipping behavior নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic pan and zoom

InteractiveViewer(
  child: Container(
    width: 600,
    height: 600,
    color: Colors.teal,
    child: const Center(child: Text('Pan and zoom')),
  ),
);

📌 B. Disable pan

InteractiveViewer(
  panEnabled: false,
  child: const FlutterLogo(size: 300),
);

📌 C. Disable scale

InteractiveViewer(
  scaleEnabled: false,
  child: const FlutterLogo(size: 300),
);

📌 D. Restrict pan to horizontal

InteractiveViewer(
  panAxis: PanAxis.horizontal,
  child: const FlutterLogo(size: 500),
);

📌 E. Allow pan outside child boundary

InteractiveViewer(
  boundaryMargin: const EdgeInsets.all(100),
  child: const FlutterLogo(size: 300),
);

📌 F. Reset transformation

transformationController.value = Matrix4.identity();

📌 G. Convert viewport point to scene point

final scenePoint = transformationController.toScene(
  const Offset(100, 100),
);

📌 H. Listen to transformation changes

transformationController.addListener(() {
  debugPrint('${transformationController.value}');
});

📌 I. Use InteractiveViewer.builder

InteractiveViewer.builder(
  builder: (context, viewport) {
    // Build only the content intersecting the visible viewport.
    return const SizedBox(width: 2000, height: 2000);
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InteractiveViewer
- InteractiveViewerWidgetBuilder
- TransformationController
- Matrix4
- PanAxis
- Clip
- Quad
- Offset
- GestureScaleStartDetails
- GestureScaleUpdateDetails
- GestureScaleEndDetails
- ValueNotifier

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a large child and pan in all directions.
2. Pinch to zoom in and out.
3. Change minScale and maxScale.
4. Disable pan and test scale.
5. Disable scale and test pan.
6. Compare all PanAxis values.
7. Change boundaryMargin.
8. Use constrained false with a large canvas.
9. Reset transformation using TransformationController.
10. Convert a viewport point using toScene().
11. Test clipBehavior Clip.none and observe gesture boundary.
12. Build a large diagram using InteractiveViewer.builder.

================================================================================
*/
