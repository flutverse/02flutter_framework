import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() => runApp(const QRImageViewPracticeApp());

class QRImageViewPracticeApp extends StatelessWidget {
  const QRImageViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: QRImageViewPracticePage(),
    );
  }
}

class QRImageViewPracticePage extends StatefulWidget {
  const QRImageViewPracticePage({super.key});

  @override
  State<QRImageViewPracticePage> createState() =>
      _QRImageViewPracticePageState();
}

class _QRImageViewPracticePageState extends State<QRImageViewPracticePage> {
  final TextEditingController _dataController =
      TextEditingController(text: 'https://flutter.dev');

  String _qrData = 'https://flutter.dev';

  @override
  void dispose() {
    _dataController.dispose();
    super.dispose();
  }

  void _generateQR() {
    final value = _dataController.text.trim();
    if (value.isEmpty) return;

    setState(() => _qrData = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QRImageView Practice')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _dataController,
            decoration: const InputDecoration(
              labelText: 'QR content',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _generateQR(),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _generateQR,
            child: const Text('Generate QR'),
          ),
          const SizedBox(height: 24),
          Center(
            child: QrImageView(
              data: _qrData,
              version: QrVersions.auto,
              size: 240,
              padding: const EdgeInsets.all(12),
              backgroundColor: Colors.white,
              errorCorrectionLevel: QrErrorCorrectLevel.M,
              gapless: true,
              semanticsLabel: 'QR code for $_qrData',
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: Colors.black,
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 12),
          SelectableText(
            _qrData,
            textAlign: TextAlign.center,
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

1. qr_flutter package QrImageView widget দিয়ে QR code render করে।
2. data QR code-এর encoded text/URL।
3. QrVersions.auto data length অনুযায়ী QR version select করে।
4. size QR image-এর square dimension।
5. padding QR modules-এর চারপাশে quiet-zone spacing দেয়।
6. backgroundColor QR background color।
7. errorCorrectionLevel damage/obscuring tolerance configure করে।
8. eyeStyle finder pattern corners customize করে।
9. dataModuleStyle QR data modules customize করে।
10. TextEditingController input নেয়; _qrData state update হলে নতুন QR render হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – QRIMAGEVIEW
================================================================================

📌 QrImageView কী?
   - qr_flutter external package-এর StatefulWidget।
   - String data থেকে QR code generate ও render করে।
   - QR code content scan করা যায়; image নিজে scanner নয়।

📌 Important behavior:
   1. data required; empty/invalid/too long data error state দিতে পারে।
   2. version QrVersions.auto অথবা explicit 1–40।
   3. size null হলে shortest available constraint অনুযায়ী size নেয়।
   4. errorCorrectionLevel L/M/Q/H-এর মধ্যে একটি।
   5. padding QR code-এর quiet zone/outer spacing।
   6. backgroundColor transparent বা solid হতে পারে।
   7. foregroundColor deprecated; eyeStyle ও dataModuleStyle-এর color ব্যবহার করো।
   8. embeddedImage QR center-এ logo/image overlay করে।
   9. Embedded image বেশি বড় হলে scan reliability কমে যেতে পারে।
   10. semanticsLabel screen reader-এর জন্য QR content describe করে।

📌 শেখার লক্ষ্য:
   - QR data ও version বোঝা।
   - Error correction level configure করা।
   - Eye/data module styling করা।
   - Embedded image ও accessibility label ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – QRIMAGEVIEW
================================================================================

📌 Package:

qr_flutter: ^4.1.0

📌 Import:

import 'package:qr_flutter/qr_flutter.dart';

📌 Constructor:

QrImageView({
  required String data,
  Key? key,
  double? size,
  EdgeInsets padding = const EdgeInsets.all(10.0),
  Color backgroundColor = Colors.transparent,
  @Deprecated('Use colors in eyeStyle and dataModuleStyle instead.')
  Color? foregroundColor = Colors.black,
  int version = QrVersions.auto,
  int errorCorrectionLevel = QrErrorCorrectLevel.L,
  QrErrorBuilder? errorStateBuilder,
  bool constrainErrorBounds = true,
  bool gapless = true,
  ImageProvider<Object>? embeddedImage,
  QrEmbeddedImageStyle? embeddedImageStyle,
  String semanticsLabel = 'qr code',
  QrEyeStyle eyeStyle = const QrEyeStyle(
    eyeShape: QrEyeShape.square,
    color: Colors.black,
  ),
  QrDataModuleStyle dataModuleStyle = const QrDataModuleStyle(
    dataModuleShape: QrDataModuleShape.square,
    color: Colors.black,
  ),
  bool embeddedImageEmitsError = false,
})

1. data → String
   - Required; QR code-এ encode হওয়া content।

2. size → double?
   - QR code square size।
   - null হলে constraints অনুযায়ী।

3. padding → EdgeInsets
   - Default EdgeInsets.all(10.0)।
   - QR code-এর চারপাশের quiet-zone padding।

4. backgroundColor → Color
   - Default transparent।

5. foregroundColor → Color?
   - Deprecated; eyeStyle/dataModuleStyle color use করো।

6. version → int
   - Default QrVersions.auto।
   - Explicit version 1–40 অথবা auto।

7. errorCorrectionLevel → int
   - Default QrErrorCorrectLevel.L।

8. errorStateBuilder → QrErrorBuilder?
   - QR generation failure-এর custom UI।

9. constrainErrorBounds → bool
   - Error widget QR boundary-তে constrained হবে কি না।

10. gapless → bool
    - Adjacent QR modules-এর gapless rendering।

11. embeddedImage → ImageProvider<Object>?
    - QR center overlay image।

12. embeddedImageStyle → QrEmbeddedImageStyle
    - Embedded image size/style।

13. semanticsLabel → String
    - Accessibility description।

14. eyeStyle → QrEyeStyle
    - Finder pattern eye appearance।

15. dataModuleStyle → QrDataModuleStyle
    - QR data module appearance।

16. embeddedImageEmitsError → bool
    - Embedded image load failure QR error builder trigger করবে কি না।

================================================================================
🇧🇩 4.1 QRVERSIONS – VERSION CONSTANTS
================================================================================

1. QrVersions.auto
   - Data length অনুযায়ী suitable version select করে।

2. QrVersions (1–40)
   - QR code capacity/dimension version।
   - Version বাড়লে capacity বাড়ে, module size/density-ও বাড়ে।

📌 Higher version মানেই সবসময় better নয়; data content ও physical print/display size বিবেচনা করো।

================================================================================
🇧🇩 4.2 QRERRORCORRECTLEVEL – ERROR CORRECTION
================================================================================

1. QrErrorCorrectLevel.L
   - Approx. 7% recovery।

2. QrErrorCorrectLevel.M
   - Approx. 15% recovery।

3. QrErrorCorrectLevel.Q
   - Approx. 25% recovery।

4. QrErrorCorrectLevel.H
   - Approx. 30% recovery।

📌 Higher correction level সাধারণত বেশি QR modules ব্যবহার করে।
📌 Center logo থাকলে higher correction level helpful হতে পারে, কিন্তু scan test আবশ্যক।

================================================================================
🇧🇩 4.3 QREYESTYLE – FINDER PATTERN STYLE
================================================================================

QrEyeStyle({
  QrEyeShape eyeShape = QrEyeShape.square,
  Color color = Colors.black,
})

1. eyeShape → QrEyeShape
   - Finder pattern corner shape।

2. color → Color
   - Eye color।

📌 QrEyeShape:
   - square
   - circle

================================================================================
🇧🇩 4.4 QRDATAMODULESTYLE – DATA MODULE STYLE
================================================================================

QrDataModuleStyle({
  QrDataModuleShape dataModuleShape = QrDataModuleShape.square,
  Color color = Colors.black,
})

1. dataModuleShape → QrDataModuleShape
   - QR data module shape।

2. color → Color
   - Data module color।

📌 QrDataModuleShape:
   - square
   - circle

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. QrImageView
   - QR code display widget।

2. QrPainter
   - QR code CustomPainter।

3. QrCode
   - Encoded QR data model।

4. QrVersions
   - QR version constants।

5. QrErrorCorrectLevel
   - Error correction level constants।

6. QrEyeStyle
   - Finder pattern style।

7. QrDataModuleStyle
   - Data module style।

8. QrEmbeddedImageStyle
   - Center embedded image style।

9. QrValidator
   - QR data validation/pre-render utility।

10. QrValidationResult
    - QR validation result object।

11. MobileScanner
    - QR/barcode scanner; QRImageView-এর বিপরীত কাজ।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic QR

QrImageView(
  data: 'https://flutter.dev',
  version: QrVersions.auto,
  size: 200,
);

📌 B. Error correction

QrImageView(
  data: 'MicroLabBD',
  errorCorrectionLevel: QrErrorCorrectLevel.H,
);

📌 C. Custom eye/data module

QrImageView(
  data: 'Flutter',
  eyeStyle: const QrEyeStyle(
    eyeShape: QrEyeShape.circle,
    color: Colors.teal,
  ),
  dataModuleStyle: const QrDataModuleStyle(
    dataModuleShape: QrDataModuleShape.circle,
    color: Colors.teal,
  ),
);

📌 D. Embedded logo

QrImageView(
  data: 'https://example.com',
  embeddedImage: const AssetImage('assets/images/logo.png'),
  embeddedImageStyle: const QrEmbeddedImageStyle(
    size: Size(48, 48),
  ),
  errorCorrectionLevel: QrErrorCorrectLevel.H,
);

📌 E. Custom error state

QrImageView(
  data: longContent,
  errorStateBuilder: (context, error) {
    return const Center(child: Text('Unable to generate QR'));
  },
);

📌 F. Export QR image
   - QrPainter/QR validation result APIs দিয়ে image data generate করা যায়।
   - Export resolution ও image format নির্ধারণ করে bytes/file save করো।

📌 G. Scan test
   - Generated QR different phone/camera/scanner দিয়ে scan করো।
   - Low contrast, small size, large logo ও high data length test করো।

📌 H. Security
   - QR content scan করলেই trusted হয় না।
   - URL display/confirm ছাড়া automatically launch করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- QrImageView
- QrPainter
- QrCode
- QrVersions
- QrErrorCorrectLevel
- QrEyeStyle
- QrEyeShape
- QrDataModuleStyle
- QrDataModuleShape
- QrEmbeddedImageStyle
- QrValidator
- QrValidationResult
- MobileScanner

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and scan the generated QR.
2. Change QR data to a plain text string.
3. Generate QR for a URL/email/phone number.
4. Change size and padding.
5. Compare error correction L/M/Q/H.
6. Change eyeShape and dataModuleShape.
7. Add an embedded logo.
8. Implement errorStateBuilder.
9. Export QR as PNG bytes.
10. Explain the difference between QrImageView and MobileScanner.

================================================================================
*/
