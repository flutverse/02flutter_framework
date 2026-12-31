import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:signature/signature.dart';

void main() => runApp(const SignCanvasPracticeApp());

class SignCanvasPracticeApp extends StatelessWidget {
  const SignCanvasPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: SignCanvasPracticePage(),
    );
  }
}

class SignCanvasPracticePage extends StatefulWidget {
  const SignCanvasPracticePage({super.key});

  @override
  State<SignCanvasPracticePage> createState() => _SignCanvasPracticePageState();
}

class _SignCanvasPracticePageState extends State<SignCanvasPracticePage> {
  late final SignatureController _controller = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.teal,
    exportBackgroundColor: Colors.white,
    exportPenColor: Colors.teal,
  );

  Uint8List? _signatureBytes;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveSignature() async {
    if (_controller.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please sign before saving')),
      );
      return;
    }

    final bytes = await _controller.toPngBytes();

    if (!mounted || bytes == null) return;

    setState(() => _signatureBytes = bytes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Canvas Practice')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.teal),
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            child: Signature(
              controller: _controller,
              width: double.infinity,
              height: 220,
              backgroundColor: Colors.white,
              placeholder: const Center(
                child: Text(
                  'Sign here',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: _controller.canUndo ? _controller.undo : null,
                    icon: const Icon(Icons.undo),
                    label: const Text('Undo'),
                  ),
                  OutlinedButton.icon(
                    onPressed: _controller.canRedo ? _controller.redo : null,
                    icon: const Icon(Icons.redo),
                    label: const Text('Redo'),
                  ),
                  TextButton.icon(
                    onPressed: _controller.clear,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Clear'),
                  ),
                  FilledButton.icon(
                    onPressed: _saveSignature,
                    icon: const Icon(Icons.save),
                    label: const Text('Save preview'),
                  ),
                ],
              );
            },
          ),
          if (_signatureBytes != null) ...[
            const SizedBox(height: 20),
            const Text(
              'Exported PNG',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Image.memory(_signatureBytes!, fit: BoxFit.contain),
          ],
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. SignatureController points, pen style ও canvas actions manage করে।
2. Signature widget controller-এর drawing points render করে।
3. width/height canvas dimensions define করে।
4. backgroundColor live canvas background।
5. placeholder empty canvas-এ instruction দেখায়।
6. controller.canUndo/canRedo undo/redo availability জানায়।
7. controller.clear() canvas clear করে।
8. controller.toPngBytes() signature PNG bytes export করে।
9. Image.memory() exported Uint8List preview দেখায়।
10. SignatureController State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SIGNATURE
================================================================================

📌 Signature কী?
   - signature package-এর Signature widget; touch, stylus বা pointer input দিয়ে signature আঁকতে দেয়।
   - এটি StatefulWidget।
   - SignatureController required; drawing points ও editing operations manage করে।

📌 Important behavior:
   1. controller required।
   2. width/height null হলে widget available maximum constraints নিতে পারে।
   3. Row/Column/Flex-এর ভিতরে dimensions না দিলে Expanded/Flexible প্রয়োজন হতে পারে।
   4. backgroundColor live canvas background।
   5. placeholder canvas empty থাকলে show হয়।
   6. dynamicPressureSupported pressure-aware stroke width support করে, device support থাকলে।
   7. SignatureController.isEmpty/isNotEmpty দিয়ে drawing আছে কি না check করা যায়।
   8. toPngBytes() no points থাকলে null return করে।
   9. points export করে controller-এ পুনরায় initialize করা যায়।
   10. Controller ChangeNotifier; owner State.dispose()-এ dispose করতে হবে।

📌 শেখার লক্ষ্য:
   - Signature ও SignatureController relationship বোঝা।
   - Draw/clear/undo/redo operations ব্যবহার করা।
   - PNG/SVG export করা।
   - Controller points persist/reconstruct করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SIGNATURE WIDGET
================================================================================

📌 Package:

signature: ^6.4.0

📌 Import:

import 'package:signature/signature.dart';

📌 Constructor:

const Signature({
  required SignatureController controller,
  Key? key,
  Color backgroundColor = Colors.grey,
  bool dynamicPressureSupported = false,
  double? width,
  double? height,
  Widget? placeholder,
})

1. controller → SignatureController
   - Required; drawing state/controller।

2. backgroundColor → Color
   - Default Colors.grey।
   - Canvas background color।

3. dynamicPressureSupported → bool
   - Default false।
   - Device pressure support থাকলে dynamic stroke width।

4. width → double?
   - Canvas width; null হলে constraints অনুযায়ী।

5. height → double?
   - Canvas height; null হলে constraints অনুযায়ী।

6. placeholder → Widget?
   - Canvas empty থাকলে displayed widget।

📌 Signature widget-এর নিজস্ব clear/undo/export methods নেই; controller ব্যবহার করো।

================================================================================
🇧🇩 4.1 SIGNATURECONTROLLER – CONSTRUCTOR
================================================================================

SignatureController({
  List<Point>? points,
  bool disabled = false,
  Color penColor = Colors.black,
  StrokeCap strokeCap = StrokeCap.butt,
  StrokeJoin strokeJoin = StrokeJoin.miter,
  double penStrokeWidth = 3.0,
  Color? exportBackgroundColor,
  Color? exportPenColor,
  VoidCallback? onDrawStart,
  VoidCallback? onDrawMove,
  VoidCallback? onDrawEnd,
})

1. points → List<Point>?
   - Existing signature points দিয়ে initialize করে।

2. disabled → bool
   - Default false; drawing interaction disable করে।

3. penColor → Color
   - Live drawing pen color।

4. strokeCap → StrokeCap
   - Stroke line end shape।

5. strokeJoin → StrokeJoin
   - Stroke segment join shape।

6. penStrokeWidth → double
   - Drawing line width।

7. exportBackgroundColor → Color?
   - Exported PNG background।

8. exportPenColor → Color?
   - Exported signature stroke color।

9. onDrawStart/onDrawMove/onDrawEnd
   - Drawing interaction callbacks।

================================================================================
🇧🇩 4.2 SIGNATURECONTROLLER – IMPORTANT PROPERTIES
================================================================================

1. canUndo → bool
   - Undo action available কি না।

2. canRedo → bool
   - Redo action available কি না।

3. isEmpty → bool
   - Canvas empty কি না।

4. isNotEmpty → bool
   - Canvas-এ signature আছে কি না।

5. disabled ↔ bool
   - Drawing disabled/enabled state।

6. points ↔ List<Point>
   - Current signature 2D points।

7. value ↔ List<Point>
   - ValueNotifier current value।

8. penColor → Color
   - Current pen color; constructor-defined।

9. penStrokeWidth → double
   - Current pen stroke width।

10. exportBackgroundColor → Color?
    - PNG export background।

11. exportPenColor → Color?
    - PNG export pen color।

12. onDrawStart/onDrawMove/onDrawEnd
    - Drawing callbacks; getter/setter।

13. defaultWidth/defaultHeight → int?
    - Existing points থেকে estimated drawing bounds।

14. minXValue/maxXValue/minYValue/maxYValue → double?
    - Point bounds।

================================================================================
🇧🇩 4.3 SIGNATURECONTROLLER – IMPORTANT METHODS
================================================================================

1. clear() → void
   - Canvas points/actions clear করে।

2. undo() → void
   - Last drawing action undo করে।

3. redo() → void
   - Last undone action restore করে।

4. toPngBytes({int? height, int? width}) → Future<Uint8List?>
   - PNG bytes export করে; empty canvas হলে null।

5. toImage({int? width, int? height}) → Future<ui.Image?>
   - Canvas ui.Image export করে।

6. toRawSVG({
     int? width,
     int? height,
     double minDistanceBetweenPoints = 3,
   }) → String?
   - Raw SVG string export করে।

7. toSVG({...}) → SvgPicture?
   - SVG widget export করে।

8. pointsToStrokes(double minDistanceBetweenPoints)
   → List<List<Point>>
   - Points-কে strokes-এ group করে।

9. pushCurrentStateToUndoStack() → void
   - Current state undo stack-এ রাখে।

10. dispose() → void
    - ChangeNotifier resources release করে।

================================================================================
🇧🇩 4.4 POINT – DRAWING DATA
================================================================================

1. Point
   - Signature path-এর 2D drawing point।
   - SignatureController.points List<Point> হিসেবে return করে।
   - Existing points দিয়ে SignatureController পুনরায় initialize করা যায়।

📌 Point data application storage-এ persist করার আগে serialization format define করো।
📌 PNG export image; points export editable/reconstructable drawing data।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SignatureController
   - Signature drawing state ও editing operations।

2. Signature
   - Signature canvas widget।

3. Point
   - 2D drawing point।

4. ChangeNotifier
   - Controller listener notification base class।

5. ValueNotifier<List<Point>>
   - Current drawing points state।

6. Uint8List
   - Exported PNG bytes।

7. Image.memory
   - Exported signature preview।

8. StrokeCap
   - Stroke endpoint shape।

9. StrokeJoin
   - Stroke segment join shape।

10. SvgPicture
    - flutter_svg SVG widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic controller

final controller = SignatureController(
  penStrokeWidth: 4,
  penColor: Colors.black,
  exportBackgroundColor: Colors.white,
);

📌 B. Clear canvas

controller.clear();

📌 C. Undo/redo

controller.undo();
controller.redo();

📌 D. Export PNG

final Uint8List? bytes = await controller.toPngBytes();

📌 E. Export SVG

final String? svg = controller.toRawSVG();

📌 F. Restore existing points

final savedPoints = controller.points;

final restoredController = SignatureController(
  points: savedPoints,
);

📌 G. Disable drawing

controller.disabled = true;

📌 H. Form validation
   - FormField validator-এ controller.isEmpty check করে signature required rule implement করো।
   - SignatureController নিজে FormField নয়।

📌 I. Save data
   - PNG bytes image preview/upload-এর জন্য।
   - Points list editable signature reconstruction-এর জন্য।
   - Sensitive signature data securely store/transmit করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Signature
- SignatureController
- Point
- StrokeCap
- StrokeJoin
- ChangeNotifier
- ValueNotifier<List<Point>>
- Uint8List
- Image.memory
- SvgPicture
- FormField
- FormState

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and draw a signature.
2. Clear the canvas.
3. Test undo and redo.
4. Change penColor and penStrokeWidth.
5. Disable drawing using controller.disabled.
6. Export signature as PNG bytes.
7. Display exported bytes with Image.memory().
8. Export signature as SVG.
9. Save points and restore them into a new controller.
10. Add a FormField validator that requires a non-empty signature.

================================================================================
*/
