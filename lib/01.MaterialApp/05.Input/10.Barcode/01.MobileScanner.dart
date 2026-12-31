import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

void main() => runApp(const MobileScannerPracticeApp());

class MobileScannerPracticeApp extends StatelessWidget {
  const MobileScannerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: MobileScannerPracticePage(),
    );
  }
}

class MobileScannerPracticePage extends StatefulWidget {
  const MobileScannerPracticePage({super.key});

  @override
  State<MobileScannerPracticePage> createState() =>
      _MobileScannerPracticePageState();
}

class _MobileScannerPracticePageState extends State<MobileScannerPracticePage> {
  late final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [
      BarcodeFormat.qrCode,
      BarcodeFormat.ean13,
      BarcodeFormat.code128,
    ],
  );

  String? _lastScannedValue;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (capture.barcodes.isEmpty) return;

    final value = capture.barcodes.first.rawValue;
    if (value == null || value == _lastScannedValue) return;

    setState(() => _lastScannedValue = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MobileScanner Practice')),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
              errorBuilder: (context, error) {
                return Center(
                  child: Text(
                    'Scanner error: ${error.errorCode.name}',
                    textAlign: TextAlign.center,
                  ),
                );
              },
              placeholderBuilder: (context) {
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  _lastScannedValue == null
                      ? 'Point the camera at a barcode or QR code'
                      : 'Scanned: $_lastScannedValue',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      tooltip: 'Toggle torch',
                      onPressed: _controller.toggleTorch,
                      icon: const Icon(Icons.flash_on),
                    ),
                    IconButton(
                      tooltip: 'Switch camera',
                      onPressed: _controller.switchCamera,
                      icon: const Icon(Icons.cameraswitch),
                    ),
                    IconButton(
                      tooltip: 'Clear result',
                      onPressed: () => setState(() => _lastScannedValue = null),
                      icon: const Icon(Icons.clear),
                    ),
                  ],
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

1. MobileScannerController camera session ও barcode detection configuration manage করে।
2. DetectionSpeed.noDuplicates একই barcode বারবার emit হওয়া কমায়।
3. formats list QR, EAN-13 ও Code 128 detect করতে সীমাবদ্ধ করে।
4. MobileScanner widget live camera preview render করে।
5. onDetect BarcodeCapture দেয়; এর barcodes list থেকে rawValue read করা হয়েছে।
6. errorBuilder camera/scanner errors-এর custom UI দেখায়।
7. placeholderBuilder scanner ready হওয়ার আগে loading UI দেখায়।
8. toggleTorch() flashlight toggle করে।
9. switchCamera() front/back camera switch করে।
10. Controller State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – MOBILESCANNER
================================================================================

📌 MobileScanner কী?
   - mobile_scanner external plugin-এর StatefulWidget।
   - Live camera preview দেখায় এবং real-time barcode/QR detection করে।
   - MobileScannerController camera/detection behavior control করে।

📌 Important behavior:
   1. controller optional; provide করলে caller dispose করবে।
   2. onDetect detected BarcodeCapture callback।
   3. BarcodeCapture.barcodes এক বা একাধিক detected barcode দেয়।
   4. Barcode.rawValue decoded content দিতে পারে; null হতে পারে।
   5. DetectionSpeed.noDuplicates duplicate detections reduce করে।
   6. formats list দিয়ে barcode formats filter করা যায়।
   7. useAppLifecycleState default true; widget app lifecycle অনুযায়ী pause/resume manage করে।
   8. scanWindow web-এ supported নয়।
   9. onDetect callback-এ heavy work/network request সরাসরি করো না; debounce/queue ব্যবহার করো।
   10. Camera permission ও browser camera access handle করতে হবে।

📌 Platform support:
   - mobile_scanner 7.5.1: Android, iOS, macOS, Web।
   - Linux/Windows support এই stable version-এ নেই।
   - Android bundled ML Kit model app size কয়েক MB বাড়াতে পারে।
   - Web scanner backend browser support অনুযায়ী ভিন্ন হতে পারে।

📌 শেখার লক্ষ্য:
   - MobileScanner ও MobileScannerController relationship বোঝা।
   - BarcodeCapture/Barcode data read করা।
   - Camera, torch ও detection settings control করা।
   - Permission/lifecycle/platform limitations বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – MOBILESCANNER
================================================================================

📌 Package:

mobile_scanner: ^7.5.1

📌 Import:

import 'package:mobile_scanner/mobile_scanner.dart';

📌 Constructor:

MobileScanner({
  Key? key,
  MobileScannerController? controller,
  void Function(BarcodeCapture barcodes)? onDetect,
  void Function(Object error, StackTrace stackTrace)? onDetectError,
  BoxFit fit = BoxFit.cover,
  Widget Function(BuildContext, MobileScannerException)? errorBuilder,
  LayoutWidgetBuilder? overlayBuilder,
  WidgetBuilder? placeholderBuilder,
  Rect? scanWindow,
  double scanWindowUpdateThreshold = 0.0,
  bool useAppLifecycleState = true,
  bool tapToFocus = false,
})

1. controller → MobileScannerController?
   - Camera/detection configuration।

2. onDetect → void Function(BarcodeCapture)?
   - Barcode detect হলে callback।

3. onDetectError → void Function(Object, StackTrace)?
   - Detection stream error callback।

4. fit → BoxFit
   - Default BoxFit.cover; preview fit।

5. errorBuilder → Widget Function(BuildContext, MobileScannerException)?
   - Camera/scanner error UI।

6. overlayBuilder → LayoutWidgetBuilder?
   - Camera preview-এর উপরে custom overlay।

7. placeholderBuilder → WidgetBuilder?
   - Camera ready হওয়ার আগে placeholder।

8. scanWindow → Rect?
   - Detection region; Web-এ supported নয়।

9. scanWindowUpdateThreshold → double
   - Scan window update threshold।

10. useAppLifecycleState → bool
    - Default true; app lifecycle অনুযায়ী scanner pause/resume করবে।

11. tapToFocus → bool
    - Preview tap করলে focus point set করার সুবিধা।

================================================================================
🇧🇩 4.1 MOBILESCANNERCONTROLLER – CONSTRUCTOR
================================================================================

MobileScannerController({
  bool autoStart = true,
  Size? cameraResolution,
  CameraLensType lensType = CameraLensType.any,
  DetectionSpeed detectionSpeed = DetectionSpeed.normal,
  int detectionTimeoutMs = 250,
  CameraFacing facing = CameraFacing.back,
  List<BarcodeFormat> formats = const [],
  bool returnImage = false,
  bool torchEnabled = false,
  bool autoTorch = false,
  bool invertImage = false,
  bool autoZoom = false,
  double? initialZoom,
})

1. autoStart → bool
   - Default true; controller initialize হলে scanner start করে।

2. cameraResolution → Size?
   - Desired camera resolution।

3. lensType → CameraLensType
   - Any/wide/ultra-wide/telephoto lens preference।

4. detectionSpeed → DetectionSpeed
   - Detection frequency behavior।

5. detectionTimeoutMs → int
   - Normal detection mode-এর timeout milliseconds।

6. facing → CameraFacing
   - Back/front/external camera preference।

7. formats → List<BarcodeFormat>
   - Detect করার barcode format allow-list; empty হলে supported formats।

8. returnImage → bool
   - BarcodeCapture.image bytes include করবে কি না।

9. torchEnabled → bool
   - Start-এর সময় torch on/off।

10. autoTorch → bool
    - Low light-এ torch automatically on করার চেষ্টা।

11. invertImage → bool
    - White-on-black barcode detection-এর জন্য image invert; performance cost আছে।

12. autoZoom → bool
    - Barcode দূরে হলে supported camera-তে automatic zoom।

13. initialZoom → double?
    - Initial camera zoom scale।

================================================================================
🇧🇩 4.2 MOBILESCANNERCONTROLLER – IMPORTANT PROPERTIES
================================================================================

1. autoStart → bool
2. autoTorch → bool
3. autoZoom → bool
4. barcodes → Stream<BarcodeCapture>
5. cameraResolution → Size?
6. detectionSpeed → DetectionSpeed
7. detectionTimeoutMs → int
8. facing → CameraFacing
9. formats → List<BarcodeFormat>
10. initialZoom → double?
11. invertImage → bool
12. lensType → CameraLensType
13. returnImage → bool
14. torchEnabled → bool
15. value → MobileScannerState

================================================================================
🇧🇩 4.3 MOBILESCANNERCONTROLLER – IMPORTANT METHODS
================================================================================

1. start({CameraFacing? cameraDirection, CameraLensType? cameraLensType})
   → Future<void>
   - Barcode scanning start করে।

2. stop() → Future<void>
   - Camera stop করে।

3. pause() → Future<void>
   - Camera pause করে।

4. toggleTorch() → Future<void>
   - Flashlight on/off করে।

5. switchCamera([SwitchCameraOption option = const ToggleDirection()])
   → Future<void>
   - Camera direction/lens switch করে।

6. setZoomScale(double zoomScale) → Future<void>
   - Camera zoom scale set করে।

7. resetZoomScale() → Future<void>
   - Default zoom restore করে।

8. setFocusPoint(Offset position) → Future<void>
   - Focus point set করে।

10. MobileScannerPlatform.instance.analyzeImage(
      String path, {List<BarcodeFormat> formats = const []})
    → Future<BarcodeCapture?>
    - Supported platform-এ local image file analyze করে; Web-এ supported নয়।

11. getSupportedLenses({CameraFacing? facing})
    → Future<Set<CameraLensType>>
    - Supported lens list দেয়।

12. getBestCloseRangeScanningLens({CameraFacing facing = CameraFacing.back})
    → Future<CameraLensType?>
    - Close-range scanning-এর উপযোগী lens দেয়।

13. pause() → Future<void>
    - Camera pause করে; resume করতে start() call করো।

14. dispose() → Future<void>
    - Controller resources release করে।

================================================================================
🇧🇩 4.4 BARCODECAPTURE & BARCODE – RESULT DATA
================================================================================

📌 BarcodeCapture:

1. barcodes → List<Barcode>
   - Detected barcode objects।

2. image → Uint8List?
   - returnImage true হলে captured frame bytes।

3. size → Size
   - Captured image size, যেখানে supported।

📌 Barcode:

1. rawValue → String?
   - Raw decoded value।

2. displayValue → String?
   - Human-readable display value।

3. format → BarcodeFormat
   - Barcode format।

4. type → BarcodeType
   - Barcode content type।

5. rawBytes → Uint8List?
   - Raw encoded bytes, backend/format অনুযায়ী unavailable হতে পারে।

6. boundingBox → Rect
   - Barcode bounds, যেখানে supported।

7. corners → List<Offset>
   - Barcode corner points, যেখানে supported।

================================================================================
🇧🇩 4.5 DETECTIONSPEED / BARCODEFORMAT / CAMERAFACING
================================================================================

📌 DetectionSpeed:
1. DetectionSpeed.normal
   - Normal detection with timeout।
2. DetectionSpeed.noDuplicates
   - Same barcode duplicate callback কমায়।
3. DetectionSpeed.unrestricted
   - Every detection event allow করে; processing load বেশি হতে পারে।

📌 CameraFacing:
1. back
2. front
3. external

📌 CameraLensType:
1. CameraLensType.any
2. CameraLensType.normal
3. CameraLensType.wide
4. CameraLensType.zoom

📌 BarcodeFormat:
   - qrCode, ean13, ean8, code128, code39, upcA, upcE, pdf417, dataMatrix, aztec,
     codabar, itf, unknown ইত্যাদি।
   - Exact enum values package version অনুযায়ী যাচাই করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. MobileScannerController
   - Camera/detection controller।

2. BarcodeCapture
   - Detection event result।

3. Barcode
   - Decoded barcode data।

4. MobileScannerState
   - Controller current state।

5. MobileScannerException
   - Scanner/camera error।

6. DetectionSpeed
   - Detection rate strategy।

7. BarcodeFormat
   - Barcode symbology enum।

8. CameraFacing
   - Front/back/external camera enum।

9. CameraLensType
   - Lens preference enum।

10. ScanWindowUtils
    - Scan window geometry helper।

11. MobileScannerPlatform
    - Platform implementation interface; analyzeImage() এখানেই expose করা হয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. QR only

MobileScannerController(
  formats: const [BarcodeFormat.qrCode],
);

📌 B. Listen to barcode stream

_controller.barcodes.listen((capture) {
  for (final barcode in capture.barcodes) {
    debugPrint(barcode.rawValue);
  }
});

📌 C. Toggle torch

await controller.toggleTorch();

📌 D. Switch camera

await controller.switchCamera();

📌 E. Pause/resume

await controller.stop();
await controller.start();

📌 F. Analyze an image

final result = await MobileScannerPlatform.instance.analyzeImage(
  '/path/to/image.jpg',
);

📌 G. Overlay builder

MobileScanner(
  overlayBuilder: (context, constraints) {
    return const IgnorePointer(
      child: Center(child: Icon(Icons.qr_code_scanner, size: 180)),
    );
  },
);

📌 H. Permission/configuration
   - iOS Info.plist-এ NSCameraUsageDescription যোগ করো।
   - Android camera permission plugin manifest-এ configure করে; app-specific permission flow test করো।
   - Web browser camera permission ও secure context requirements মানতে হবে।

📌 I. Platform notes
   - 7.5.1 stable: Android/iOS/macOS/Web।
   - scanWindow Web-এ supported নয়।
   - Windows/Linux দরকার হলে stable package support verify করো; beta 8.0.0 Windows support যোগ করেছে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MobileScanner
- MobileScannerController
- MobileScannerState
- MobileScannerException
- BarcodeCapture
- Barcode
- BarcodeFormat
- BarcodeType
- DetectionSpeed
- CameraFacing
- CameraLensType
- SwitchCameraOption
- ScanWindowUtils
- CameraPreview

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on a camera-supported platform.
2. Scan a QR code and display rawValue.
3. Restrict scanner to QR codes only.
4. Change DetectionSpeed.
5. Toggle torch.
6. Switch front/back camera.
7. Pause and resume scanner.
8. Add a custom overlayBuilder scan frame.
9. Analyze a saved image with analyzeImage().
10. Explain stable platform support versus beta Windows support.

================================================================================
*/
