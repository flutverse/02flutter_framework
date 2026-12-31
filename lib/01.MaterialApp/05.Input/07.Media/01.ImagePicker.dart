import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

void main() => runApp(const ImagePickerPracticeApp());

class ImagePickerPracticeApp extends StatelessWidget {
  const ImagePickerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ImagePickerPracticePage(),
    );
  }
}

class ImagePickerPracticePage extends StatefulWidget {
  const ImagePickerPracticePage({super.key});

  @override
  State<ImagePickerPracticePage> createState() => _ImagePickerPracticePageState();
}

class _ImagePickerPracticePageState extends State<ImagePickerPracticePage> {
  final ImagePicker _picker = ImagePicker();

  Uint8List? _imageBytes;
  String? _imageName;
  String? _errorMessage;
  bool _isPicking = false;

  Future<void> _pickImage(ImageSource source) async {
    setState(() {
      _isPicking = true;
      _errorMessage = null;
    });

    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
        requestFullMetadata: false,
      );

      if (image == null) return;

      final bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        _imageBytes = bytes;
        _imageName = image.name;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) {
        setState(() => _isPicking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ImagePicker Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: _isPicking
                      ? null
                      : () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library),
                  label: const Text('Gallery'),
                ),
                OutlinedButton.icon(
                  onPressed: _isPicking
                      ? null
                      : () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Camera'),
                ),
              ],
            ),
            if (_isPicking) ...[
              const SizedBox(height: 16),
              const CircularProgressIndicator(),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 20),
            Expanded(
              child: _imageBytes == null
                  ? const Center(child: Text('No image selected'))
                  : Column(
                      children: [
                        Expanded(
                          child: Image.memory(
                            _imageBytes!,
                            fit: BoxFit.contain,
                          ),
                        ),
                        if (_imageName != null) Text(_imageName!),
                      ],
                    ),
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

1. ImagePicker package native/browser image selection ও camera capture API দেয়।
2. ImagePicker instance দিয়ে pickImage() call করা হয়েছে।
3. ImageSource.gallery gallery picker open করে।
4. ImageSource.camera camera capture flow open করে।
5. pickImage() XFile? return করে; cancel করলে null।
6. maxWidth/maxHeight image dimensions limit করে।
7. imageQuality 0–100 quality setting দেয়; platform/format অনুযায়ী effect ভিন্ন।
8. XFile.readAsBytes() image bytes memory-তে read করে।
9. Image.memory() Uint8List দিয়ে image preview দেখায়; native path-এর উপর নির্ভর করে না।
10. mounted check-এর পরে state update করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – IMAGE PICKER
================================================================================

📌 ImagePicker কী?
   - image_picker external Flutter plugin।
   - Gallery থেকে image select অথবা camera দিয়ে photo capture করে।
   - Selected image XFile abstraction হিসেবে return করে।

📌 Important platform support:
   - Android: SDK 24+
   - iOS: iOS 13+
   - Web: browser file chooser/camera input
   - macOS: 10.15+
   - Windows/Linux: limited image selection support
   - Desktop camera capture default-এ supported নয়; custom camera delegate configure করা যায়।

📌 Important behavior:
   1. ImagePicker Widget নয়; plugin API class।
   2. pickImage() single image; pickMultiImage() multiple images।
   3. pickMedia() single image/video; pickMultipleMedia() multiple media।
   4. pickVideo() video select/capture করে।
   5. User cancel করলে single picker null return করে; multi picker empty list।
   6. XFile path platform-specific; Web-এর জন্য path-based File API assume করো না।
   7. XFile.readAsBytes() cross-platform image preview-এ ব্যবহার করা যায়।
   8. Android activity memory pressure-এ destroy হলে retrieveLostData() ব্যবহার করো।
   9. iOS-এ usage description keys Info.plist-এ প্রয়োজন।
   10. Image quality/dimensions reduce করলে upload/storage/memory cost কমে।

📌 শেখার লক্ষ্য:
   - Gallery ও camera source ব্যবহার করা।
   - XFile readAsBytes() দিয়ে preview করা।
   - Multi-image/video picker methods বোঝা।
   - Platform setup ও lost data recovery বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGEPICKER
================================================================================

📌 Package:

image_picker: ^1.2.4

📌 Import:

import 'package:image_picker/image_picker.dart';

📌 Constructor:

ImagePicker()

📌 Static property:
1. ImagePicker.platform → ImagePickerPlatform
   - Plugin-এর platform implementation interface; সাধারণ usage-এ সরাসরি দরকার হয় না।

📌 Important methods:

1. pickImage({
     required ImageSource source,
     double? maxWidth,
     double? maxHeight,
     int? imageQuality,
     CameraDevice preferredCameraDevice = CameraDevice.rear,
     bool requestFullMetadata = true,
   }) → Future<XFile?>

   - Single image select/capture করে।
   - Cancel হলে null।

2. pickMultiImage({
     double? maxWidth,
     double? maxHeight,
     int? imageQuality,
     bool requestFullMetadata = true,
     int? limit,
   }) → Future<List<XFile>>

   - Multiple images select করে।
   - Cancel হলে empty List।

3. pickVideo({
     required ImageSource source,
     CameraDevice preferredCameraDevice = CameraDevice.rear,
     Duration? maxDuration,
   }) → Future<XFile?>

   - Single video select/capture করে।

4. pickMedia({
     double? maxWidth,
     double? maxHeight,
     int? imageQuality,
     bool requestFullMetadata = true,
   }) → Future<XFile?>

   - Single image/video select করে।

5. pickMultipleMedia({int? limit}) → Future<List<XFile>>
   - Multiple image/video select করে।

6. pickMultiVideo({
     Duration? maxDuration,
     int? limit,
   }) → Future<List<XFile>>
   - Multiple videos select করে।

7. retrieveLostData() → Future<LostDataResponse>
   - Android activity restart-এর পরে lost picker result recover করে।

8. supportsImageSource(ImageSource source) → bool
   - Current platform-এ source support আছে কি না জানায়।

📌 Note:
   - ImagePicker 1.0+ XFile return করে; old PickedFile/getImage API removed।
   - Current package version অনুযায়ী options/parameters verify করো।

================================================================================
🇧🇩 4.1 IMAGESOURCE – ENUM
================================================================================

1. ImageSource.gallery
   - Photo library/gallery থেকে image select।

2. ImageSource.camera
   - Camera দিয়ে photo capture।

================================================================================
🇧🇩 4.2 CAMERADEVICE – ENUM
================================================================================

1. CameraDevice.rear
   - Rear camera; default।

2. CameraDevice.front
   - Front/selfie camera।

📌 CameraDevice preference সব platform-এ guarantee নয়।

================================================================================
🇧🇩 4.3 XFILE – IMPORTANT PROPERTIES AND METHODS
================================================================================

📌 XFile properties:

1. path → String
   - File path/platform reference; Web-এ native filesystem path নয়।

2. name → String
   - File name।

3. mimeType → String?
   - MIME type, যেখানে available।

📌 XFile methods:

1. readAsBytes() → Future<Uint8List>
   - File bytes memory-তে read করে।

2. readAsString() → Future<String>
   - Text content read করে।

3. length() → Future<int>
   - File length bytes-এ।

4. openRead([int? start, int? end]) → Stream<Uint8List>
   - File bytes stream করে।

5. saveTo(String path) → Future<void>
   - File নির্দিষ্ট path-এ save করে; platform support বিবেচনা করো।

================================================================================
🇧🇩 4.4 LOSTDATARESPONSE – IMPORTANT PROPERTIES
================================================================================

1. file → XFile?
   - Previous single pickImage/pickVideo/pickMedia operation-এর recovered file।

2. files → List<XFile>?
   - Previous pickMultiImage/pickMultipleMedia operation-এর recovered files।

3. exception → PlatformException?
   - Recovery error।

4. type → RetrieveType?
   - Recovered item image/video/media কোন type তা জানায়।

5. isEmpty → bool
   - Lost data response empty কি না।

📌 Android app process/activity picker চলাকালে destroy হলে startup-এ retrieveLostData() check করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImagePicker
   - Image/media picker plugin API।

2. XFile
   - cross_file package file abstraction।

3. ImageSource
   - Gallery/camera source enum।

4. CameraDevice
   - Front/rear camera preference enum।

5. LostDataResponse
   - Recovered picker data result।

6. Image
   - Widget দিয়ে image render করে।

7. Image.memory
   - Uint8List image preview।

8. Image.file
   - Native File image preview; Web-compatible নয়।

9. FilePicker
   - General file picker; image_picker-এর alternative নয়।

10. ImagePickerCameraDelegate
    - Desktop camera integration delegate।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Pick multiple images

final List<XFile> images = await picker.pickMultiImage(
  limit: 5,
  imageQuality: 80,
);

📌 B. Pick video

final XFile? video = await picker.pickVideo(
  source: ImageSource.gallery,
);

📌 C. Pick media

final XFile? media = await picker.pickMedia();

📌 D. Read image bytes

final bytes = await image.readAsBytes();

📌 E. Recover lost data

final response = await picker.retrieveLostData();

if (response.isEmpty) {
  // No lost data.
} else if (response.file != null) {
  // Restore one recovered file.
} else if (response.files != null) {
  // Restore recovered multiple files.
} else if (response.exception != null) {
  // Handle recovery error.
}

📌 F. iOS configuration
   - Info.plist-এ NSPhotoLibraryUsageDescription যোগ করো।
   - Camera use করলে NSCameraUsageDescription যোগ করো।
   - Video/audio recording use করলে NSMicrophoneUsageDescription প্রয়োজন হতে পারে।

📌 G. Android
   - Android Photo Picker modern Android-এ system UI ব্যবহার করে।
   - Image picker flow-এর জন্য সাধারণত broad storage permission যোগ করার দরকার হয় না।
   - Android activity destruction হলে retrieveLostData() handle করো।

📌 H. Desktop/Web
   - Desktop image selection support limited।
   - Camera capture desktop-এ default supported নয়।
   - Web-এ XFile bytes/data use করো; dart:io File path assume করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- ImagePicker
- XFile
- ImageSource
- CameraDevice
- LostDataResponse
- RetrieveType
- ImagePickerCameraDelegate
- Image
- Image.memory
- Image.file
- Uint8List
- Stream<Uint8List>
- FilePicker

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and select an image from gallery.
2. Capture an image using the camera.
3. Preview image with Image.memory().
4. Limit image width/height and quality.
5. Pick multiple images with a limit.
6. Pick a video from gallery.
7. Pick a single media file.
8. Implement retrieveLostData() startup recovery.
9. Test Android, iOS, Web and desktop behavior.
10. Explain why XFile is more portable than dart:io File.

================================================================================
*/
