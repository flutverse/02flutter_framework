import 'package:camera/camera.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  List<CameraDescription> cameras = [];
  String? cameraError;

  try {
    cameras = await availableCameras();
  } on CameraException catch (error) {
    cameraError = error.description ?? error.code;
  }

  runApp(
    CameraPreviewPracticeApp(
      cameras: cameras,
      cameraError: cameraError,
    ),
  );
}

class CameraPreviewPracticeApp extends StatelessWidget {
  const CameraPreviewPracticeApp({
    super.key,
    required this.cameras,
    this.cameraError,
  });

  final List<CameraDescription> cameras;
  final String? cameraError;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: CameraPreviewPracticePage(
        cameras: cameras,
        cameraError: cameraError,
      ),
    );
  }
}

class CameraPreviewPracticePage extends StatefulWidget {
  const CameraPreviewPracticePage({
    super.key,
    required this.cameras,
    this.cameraError,
  });

  final List<CameraDescription> cameras;
  final String? cameraError;

  @override
  State<CameraPreviewPracticePage> createState() =>
      _CameraPreviewPracticePageState();
}

class _CameraPreviewPracticePageState extends State<CameraPreviewPracticePage>
    with WidgetsBindingObserver {
  CameraController? _controller;
  Future<void>? _initializeFuture;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    if (widget.cameras.isNotEmpty) {
      _createController(widget.cameras.first);
    } else {
      _errorMessage = widget.cameraError ?? 'No camera is available';
    }
  }

  void _createController(CameraDescription description) {
    final controller = CameraController(
      description,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    _controller = controller;
    _initializeFuture = controller.initialize();
    _errorMessage = null;
  }

  Future<void> _handleLifecycleChange(AppLifecycleState state) async {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached) {
      final oldController = _controller;
      _controller = null;
      _initializeFuture = null;

      await oldController?.dispose();

      if (mounted) setState(() {});
    } else if (state == AppLifecycleState.resumed &&
        _controller == null &&
        widget.cameras.isNotEmpty) {
      _createController(widget.cameras.first);
      if (mounted) setState(() {});
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    unawaited(_handleLifecycleChange(state));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_controller?.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final initializeFuture = _initializeFuture;

    return Scaffold(
      appBar: AppBar(title: const Text('CameraPreview Practice')),
      body: Center(
        child: _errorMessage != null
            ? Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              )
            : controller == null || initializeFuture == null
                ? const CircularProgressIndicator()
                : FutureBuilder<void>(
                    future: initializeFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState != ConnectionState.done) {
                        return const CircularProgressIndicator();
                      }

                      if (snapshot.hasError) {
                        return Text('Camera initialization failed: ${snapshot.error}');
                      }

                      if (!controller.value.isInitialized) {
                        return const Text('Camera is not initialized');
                      }

                      return AspectRatio(
                        aspectRatio: controller.value.aspectRatio,
                        child: CameraPreview(controller),
                      );
                    },
                  ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. WidgetsFlutterBinding.ensureInitialized() plugin calls-এর আগে Flutter binding initialize করে।
2. availableCameras() device camera list return করে।
3. CameraController একটি CameraDescription ও ResolutionPreset দিয়ে তৈরি হয়।
4. initialize() camera hardware initialize করে; Future complete হওয়া পর্যন্ত preview দেখানো যাবে না।
5. FutureBuilder initialize Future-এর loading/error/success state handle করে।
6. CameraController.value.isInitialized camera readiness check করে।
7. CameraPreview(controller) live camera feed render করে।
8. CameraController.dispose() camera resources release করে।
9. WidgetsBindingObserver app lifecycle changes observe করে।
10. Camera plugin lifecycle automatically manage করে না; app নিজে inactive/resumed handle করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CAMERAPREVIEW
================================================================================

📌 CameraPreview কী?
   - camera package-এর widget; CameraController-এর live camera feed display করে।
   - এটি Widget; নিজে camera initialize করে না।
   - Initialized CameraController required।

📌 Important behavior:
   1. CameraPreview constructor-এ CameraController required।
   2. Controller.initialize() complete না হলে preview ব্যবহার করো না।
   3. CameraController.value.isInitialized true হতে হবে।
   4. CameraPreview controller-এর previewSize/aspectRatio অনুযায়ী content render করে।
   5. Optional child preview-এর উপর overlay controls/gesture widgets দেখাতে পারে।
   6. Camera permission error CameraException হিসেবে আসতে পারে।
   7. Controller dispose না করলে camera resource leak হতে পারে।
   8. App lifecycle inactive হলে camera dispose/pause করা দরকার; resumed হলে reinitialize করো।
   9. Camera plugin Android/iOS/Web support করে; desktop platform support নেই।
   10. Camera access denied/restricted হলে user-friendly error UI দেখাও।

📌 শেখার লক্ষ্য:
   - CameraDescription ও CameraController relationship বোঝা।
   - Controller initialize/dispose lifecycle বোঝা।
   - CameraPreview render করা।
   - CameraException ও app lifecycle handle করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CAMERAPREVIEW
================================================================================

📌 Package:

camera: ^0.12.2

📌 Import:

import 'package:camera/camera.dart';

📌 Constructor:

CameraPreview(
  CameraController controller, {
  Key? key,
  Widget? child,
})

1. controller → CameraController
   - Required।
   - Initialized camera controller।

2. child → Widget?
   - Preview-এর উপর overlay child render করে।

📌 CameraPreview-এর নিজস্ব controller lifecycle methods নেই।
   - Controller initialize/dispose caller manage করে।

================================================================================
🇧🇩 4.1 AVAILABLECAMERAS – FUNCTION
================================================================================

availableCameras() → Future<List<CameraDescription>>

📌 কাজ:
   - Device-এর available camera descriptions return করে।
   - Plugin binding initialize করার পরে call করো।
   - Empty list হলে camera পাওয়া যায়নি।
   - Permission/platform error হলে CameraException হতে পারে।

================================================================================
🇧🇩 4.2 CAMERACONTROLLER – CONSTRUCTOR
================================================================================

CameraController(
  CameraDescription description,
  ResolutionPreset resolutionPreset, {
  bool enableAudio = true,
  int? fps,
  int? videoBitrate,
  int? audioBitrate,
  ImageFormatGroup? imageFormatGroup,
})

1. description → CameraDescription
   - Required; target camera।

2. resolutionPreset → ResolutionPreset
   - Required; preview/capture resolution preference।

3. enableAudio → bool
   - Default true; video recording audio enable করে।

4. fps → int?
   - Preferred frame rate, platform/device support অনুযায়ী।

5. videoBitrate → int?
   - Video bitrate override।

6. audioBitrate → int?
   - Audio bitrate override।

7. imageFormatGroup → ImageFormatGroup?
   - Image stream pixel format group।

📌 Methods:

1. initialize() → Future<void>
   - Camera initialize করে।

2. dispose() → Future<void>
   - Camera resources release করে।

3. takePicture() → Future<XFile>
   - Still image capture করে।

4. startVideoRecording()
   - Video recording শুরু করে।

5. stopVideoRecording() → Future<XFile>
   - Recording stop করে এবং file return করে।

6. pauseVideoRecording()/resumeVideoRecording()
   - Supported platform-এ recording pause/resume।

7. setFlashMode(FlashMode mode)
   - Flash mode configure করে।

8. setFocusMode(FocusMode mode)
   - Auto/manual focus mode configure করে।

9. setExposureMode(ExposureMode mode)
   - Auto/manual exposure mode configure করে।

10. setZoomLevel(double zoom)
    - Zoom level configure করে।

11. getMaxZoomLevel()/getMinZoomLevel()
    - Supported zoom range দেয়।

12. startImageStream(onLatestImageAvailable)
    - Camera image stream start করে।

13. stopImageStream()
    - Image stream stop করে।

================================================================================
🇧🇩 4.3 CAMERACONTROLLER.VALUE – CAMERAVALUE
================================================================================

1. isInitialized → bool
   - Camera initialize হয়েছে কি না।

2. hasError → bool
   - Camera error আছে কি না।

3. errorDescription → String?
   - Error description।

4. aspectRatio → double
   - Preview aspect ratio।

5. previewSize → Size?
   - Preview resolution size।

6. isRecordingVideo → bool
   - Video recording চলছে কি না।

7. isStreamingImages → bool
   - Image stream active কি না।

8. flashMode → FlashMode
   - Current flash mode।

9. exposureMode → ExposureMode
   - Current exposure mode।

10. focusMode → FocusMode
    - Current focus mode।

📌 CameraValue controller-এর ValueNotifier state।

================================================================================
🇧🇩 4.4 CAMERA DESCRIPTION – IMPORTANT PROPERTIES
================================================================================

1. name → String
   - Camera device name।

2. lensDirection → CameraLensDirection
   - Front/back/external camera direction।

3. sensorOrientation → int
   - Sensor orientation degrees।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CameraController
   - Camera hardware ও preview state control করে।

2. CameraDescription
   - Camera device metadata।

3. CameraValue
   - Controller current state।

4. CameraException
   - Camera plugin error object।

5. ResolutionPreset
   - Capture/preview resolution preference।

6. CameraLensDirection
   - Front/back/external lens enum।

7. WidgetsBindingObserver
   - App lifecycle changes observe করে।

8. AppLifecycleState
   - resumed/inactive/paused/detached lifecycle values।

9. XFile
   - Captured photo/video file abstraction।

10. availableCameras()
    - Available camera list function।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Initialize controller

final controller = CameraController(
  cameraDescription,
  ResolutionPreset.medium,
  enableAudio: false,
);

await controller.initialize();

📌 B. Show preview

if (controller.value.isInitialized) {
  CameraPreview(controller);
}

📌 C. Capture image

final XFile image = await controller.takePicture();

📌 D. Change flash mode

await controller.setFlashMode(FlashMode.torch);

📌 E. Change zoom

final maxZoom = await controller.getMaxZoomLevel();
await controller.setZoomLevel(maxZoom);

📌 F. Handle lifecycle
   - WidgetsBindingObserver implement করো।
   - inactive/paused হলে controller dispose করো।
   - resumed হলে CameraController নতুন করে create ও initialize করো।
   - Camera plugin নিজে lifecycle handling করে না।

📌 G. iOS setup
   - Info.plist-এ NSCameraUsageDescription যোগ করো।
   - Audio/video recording হলে NSMicrophoneUsageDescription যোগ করো।

📌 H. Platform support
   - Android SDK 24+, iOS 13+, Web।
   - Desktop platform support নেই।
   - Web-এর camera permission/browser restrictions handle করো।

📌 I. Error handling
   - CameraAccessDenied, CameraAccessDeniedWithoutPrompt, CameraAccessRestricted,
     AudioAccessDenied ইত্যাদি CameraException code handle করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CameraPreview
- CameraController
- CameraDescription
- CameraValue
- CameraException
- ResolutionPreset
- CameraLensDirection
- FlashMode
- FocusMode
- ExposureMode
- XFile
- WidgetsBindingObserver
- AppLifecycleState
- availableCameras

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on a camera-supported device/browser.
2. Display the first available camera preview.
3. Show a loading indicator before initialization completes.
4. Handle no-camera and permission-denied states.
5. Capture an image with takePicture().
6. Switch between front and rear cameras.
7. Change ResolutionPreset.
8. Add flash and zoom controls.
9. Dispose/reinitialize the controller on app lifecycle changes.
10. Explain why CameraPreview cannot work before CameraController.initialize().

================================================================================
*/
