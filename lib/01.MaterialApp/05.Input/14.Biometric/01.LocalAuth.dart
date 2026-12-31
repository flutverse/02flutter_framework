import 'package:material_ui/material_ui.dart';
import 'package:local_auth/local_auth.dart';

void main() => runApp(const LocalAuthPracticeApp());

class LocalAuthPracticeApp extends StatelessWidget {
  const LocalAuthPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: LocalAuthPracticePage(),
    );
  }
}

class LocalAuthPracticePage extends StatefulWidget {
  const LocalAuthPracticePage({super.key});

  @override
  State<LocalAuthPracticePage> createState() => _LocalAuthPracticePageState();
}

class _LocalAuthPracticePageState extends State<LocalAuthPracticePage> {
  final LocalAuthentication _auth = LocalAuthentication();

  bool? _deviceSupported;
  bool _canCheckBiometrics = false;
  bool _isAuthenticating = false;
  bool? _authenticated;
  List<BiometricType> _availableBiometrics = [];
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _checkCapabilities();
  }

  Future<void> _checkCapabilities() async {
    try {
      final supported = await _auth.isDeviceSupported();
      final canCheck = await _auth.canCheckBiometrics;
      final biometrics = await _auth.getAvailableBiometrics();

      if (!mounted) return;

      setState(() {
        _deviceSupported = supported;
        _canCheckBiometrics = canCheck;
        _availableBiometrics = biometrics;
      });
    } on LocalAuthException catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.code.name);
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  Future<void> _authenticate() async {
    setState(() {
      _isAuthenticating = true;
      _authenticated = null;
      _errorMessage = null;
    });

    try {
      final authenticated = await _auth.authenticate(
        localizedReason: 'Authenticate to continue',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );

      if (!mounted) return;

      setState(() => _authenticated = authenticated);
    } on LocalAuthException catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.code.name);
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) {
        setState(() => _isAuthenticating = false);
      }
    }
  }

  Future<void> _cancelAuthentication() async {
    try {
      await _auth.stopAuthentication();
    } on LocalAuthException catch (error) {
      if (mounted) setState(() => _errorMessage = error.code.name);
    } catch (error) {
      if (mounted) setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) setState(() => _isAuthenticating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LocalAuth Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Device supported: ${_deviceSupported ?? 'Checking...'}'),
            Text('Can check biometrics: $_canCheckBiometrics'),
            Text(
              'Available: ${_availableBiometrics.map((item) => item.name).join(', ')}',
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _isAuthenticating ? null : _authenticate,
              icon: const Icon(Icons.fingerprint),
              label: Text(_isAuthenticating ? 'Authenticating...' : 'Authenticate'),
            ),
            if (_isAuthenticating)
              TextButton(
                onPressed: _cancelAuthentication,
                child: const Text('Cancel authentication'),
              ),
            if (_authenticated != null)
              Text(
                _authenticated! ? 'Authentication successful' : 'Not authenticated',
              ),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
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

1. LocalAuthentication instance device-local authentication APIs access করে।
2. isDeviceSupported() device local authentication support করে কি না check করে।
3. canCheckBiometrics hardware biometric check capability জানায়।
4. getAvailableBiometrics() enrolled biometric types দেয়।
5. authenticate() OS biometric authentication prompt দেখায়।
6. biometricOnly true দিলে device PIN/passcode fallback allow হয় না।
7. persistAcrossBackgrounding true mobile app background হলে retry behavior enable করে।
8. LocalAuthException structured error code দেয়।
9. stopAuthentication() active authentication cancel করার চেষ্টা করে।
10. Authentication result true/false; biometric template app-কে expose করা হয় না।

================================================================================
🇧🇩 3. LEARNING TOPIC – LOCAL AUTHENTICATION
================================================================================

📌 local_auth কী?
   - Flutter plugin; device-এর OS-provided local authentication (fingerprint, face, PIN/passcode,
     pattern বা Windows Hello) invoke করে।
   - এটি Widget নয়; LocalAuthentication service class।

📌 Important distinction:
   1. Local authentication user-এর device unlock/authentication confirm করে।
   2. এটি remote server authentication নয়।
   3. Biometric templates plugin/app access করে না।
   4. isDeviceSupported() device-level local authentication support check করে।
   5. canCheckBiometrics biometric hardware/capability check করে।
   6. getAvailableBiometrics() enrolled biometric types জানায়।
   7. authenticate() OS prompt show করে।
   8. biometricOnly true দিলে passcode/PIN fallback disabled।
   9. biometricOnly false দিলে platform-এর supported fallback method allow হয়।
   10. User cancel, system cancel, lockout, permission/setup errors আলাদাভাবে handle করো।

📌 Security:
   - LocalAuth result-কে server login/session proof হিসেবে একা ব্যবহার করো না।
   - Sensitive local data unlock করার জন্য platform secure storage/key protection-এর সঙ্গে combine করো।
   - App lifecycle backgrounding/foregrounding handle করো।
   - User-কে authentication reason স্পষ্টভাবে জানাও।

📌 Platform support (local_auth 3.0.2):
   - Android SDK 24+
   - iOS 13+
   - macOS 10.15+
   - Windows 10+
   - Web/Linux support নেই।

📌 শেখার লক্ষ্য:
   - Device support ও biometric enrollment check করা।
   - authenticate/stopAuthentication ব্যবহার করা।
   - LocalAuthException handle করা।
   - Local device authentication ও server authentication আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LOCALAUTHENTICATION
================================================================================

📌 Package:

local_auth: ^3.0.2

📌 Import:

import 'package:local_auth/local_auth.dart';

📌 Constructor:

LocalAuthentication()

📌 Important methods/properties:

1. isDeviceSupported() → Future<bool>
   - Device local authentication support করে কি না।

2. canCheckBiometrics → Future<bool>
   - Biometric capability check করতে পারবে কি না।

3. getAvailableBiometrics() → Future<List<BiometricType>>
   - Enrolled/available biometric types return করে।

4. authenticate({
     required String localizedReason,
     Iterable<AuthMessages> authMessages = const [...],
     bool biometricOnly = false,
     bool sensitiveTransaction = true,
     bool persistAcrossBackgrounding = false,
   }) → Future<bool>

   - OS authentication prompt open করে।
   - Successful authentication true; unsuccessful/cancel false বা exception হতে পারে।

5. stopAuthentication() → Future<bool>
   - In-progress authentication stop/cancel করার চেষ্টা করে।

📌 Breaking change in 3.0.0:
   - authenticate() থেকে AuthenticationOptions parameter removed।
   - biometricOnly, sensitiveTransaction, persistAcrossBackgrounding direct named parameters।
   - Most errors LocalAuthException হিসেবে throw হয়; PlatformException-only handling যথেষ্ট নয়।

================================================================================
🇧🇩 4.1 BIOMETRICTYPE – ENUM
================================================================================

1. BiometricType.face
   - Face authentication।

2. BiometricType.fingerprint
   - Fingerprint authentication।

4. BiometricType.strong
   - Android strong biometric classification।

5. BiometricType.weak
   - Android weak biometric classification।

📌 strong/weak Android classification; সব platform-এ একইভাবে available নয়।
📌 biometricOnly true Windows-এ supported নয়; Windows Hello underlying API authentication method বেছে নিতে দেয় না।
📌 getAvailableBiometrics() empty হলেও device passcode authentication support করতে পারে।

================================================================================
🇧🇩 4.2 AUTHENTICATE – IMPORTANT PARAMETERS
================================================================================

1. localizedReason → String
   - Required; OS dialog-এ authentication reason।

2. authMessages → Iterable<AuthMessages>
   - Platform-specific prompt labels/localization।

3. biometricOnly → bool
   - Default false।
   - true হলে biometric only; device PIN/passcode fallback নয়।

4. sensitiveTransaction → bool
   - Default true।
   - Platform-specific sensitive transaction precautions enable করে।

5. persistAcrossBackgrounding → bool
   - Default false।
   - Mobile app background হলে authentication foreground-এ ফিরে retry করার চেষ্টা করে।

================================================================================
🇧🇩 4.3 LOCALAUTHEXCEPTION – ERROR HANDLING
================================================================================

1. code → LocalAuthExceptionCode
   - Structured error code।

2. description → String?
   - Optional platform/error description।

📌 Common LocalAuthExceptionCode values include:
   - noBiometricHardware
   - noBiometricsEnrolled
   - noCredentialsSet
   - temporaryLockout
   - biometricLockout
   - userCanceled
   - systemCanceled
   - deviceError
   - userRequestedFallback
   - authInProgress

📌 Exact codes platform ও package version অনুযায়ী vary করতে পারে।
📌 Catch LocalAuthException এবং code অনুযায়ী user-friendly recovery UI দেখাও।

================================================================================
🇧🇩 4.4 AUTHMESSAGES – PLATFORM PROMPT CUSTOMIZATION
================================================================================

1. AuthMessages
   - Platform-specific authentication prompt text base type।

2. AndroidAuthMessages
   - Android authentication prompt labels।

3. IOSAuthMessages
   - iOS authentication prompt labels।

4. MacOSAuthMessages
   - macOS authentication prompt messages, package/platform support অনুযায়ী।

5. WindowsAuthMessages
   - Windows Hello prompt messages।

📌 AuthMessages customization-এর জন্য platform implementation package-এর current API follow করো।
📌 MacOSAuthMessages ব্যবহার করতে `package:local_auth_darwin/local_auth_darwin.dart` import করো।
📌 3.x API-তে old AndroidAuthStrings/iOSAuthStrings parameters আর ব্যবহার করো না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. LocalAuthentication
   - Device local authentication API।

2. BiometricType
   - Biometric capability enum।

3. LocalAuthException
   - Structured authentication exception।

4. LocalAuthExceptionCode
   - Authentication error code enum।

5. AuthMessages
   - Platform prompt localization base class।

6. AndroidAuthMessages
   - Android prompt strings।

7. IOSAuthMessages
   - iOS prompt strings।

8. WindowsAuthMessages
   - Windows Hello prompt strings।

9. stopAuthentication()
   - Active authentication stop করে।

10. Secure storage
    - Local secrets/keys securely store করার separate plugin/platform API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Check device support

final supported = await auth.isDeviceSupported();

📌 B. Check biometric capability

final canCheck = await auth.canCheckBiometrics;

📌 C. Get enrolled biometrics

final types = await auth.getAvailableBiometrics();

📌 D. Biometric-only authentication

final authenticated = await auth.authenticate(
  localizedReason: 'Authenticate to access private data',
  biometricOnly: true,
);

📌 E. Allow device credential fallback

final authenticated = await auth.authenticate(
  localizedReason: 'Authenticate to continue',
  biometricOnly: false,
);

📌 F. Persist across backgrounding

await auth.authenticate(
  localizedReason: 'Confirm your identity',
  persistAcrossBackgrounding: true,
);

📌 G. Stop active prompt

await auth.stopAuthentication();

📌 H. Handle structured errors

try {
  final result = await auth.authenticate(
    localizedReason: 'Authenticate to continue',
  );
} on LocalAuthException catch (error) {
  switch (error.code) {
    case LocalAuthExceptionCode.userCanceled:
    case LocalAuthExceptionCode.systemCanceled:
      // User/system cancelled.
      break;
    default:
      // Show a suitable error/recovery action.
      break;
  }
}

📌 I. Android configuration
   - MainActivity Kotlin/Java class FlutterFragmentActivity extend করতে হবে।
   - AndroidManifest.xml-এ USE_BIOMETRIC permission যোগ করো।
   - Android API 24+ required।

📌 J. iOS configuration
   - Info.plist-এ NSFaceIDUsageDescription যোগ করো।
   - Face ID usage reason clearly describe করো।

📌 K. macOS/Windows
   - Platform implementation README অনুযায়ী entitlements/capabilities configure করো।
   - Windows Hello support Windows 10+।

📌 L. Security
   - Biometric success-এর পরে app-এর own authorization/session rules verify করো।
   - High-value action-এর জন্য server-side transaction verification দরকার।
   - LocalAuth true result remote user identity guarantee করে না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- LocalAuthentication
- BiometricType
- LocalAuthException
- LocalAuthExceptionCode
- AuthMessages
- AndroidAuthMessages
- IOSAuthMessages
- MacOSAuthMessages (package:local_auth_darwin/local_auth_darwin.dart থেকে)
- WindowsAuthMessages
- authenticate
- isDeviceSupported
- canCheckBiometrics
- getAvailableBiometrics
- stopAuthentication

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on a biometric-capable device.
2. Check isDeviceSupported().
3. Check canCheckBiometrics.
4. Display getAvailableBiometrics() results.
5. Authenticate with biometricOnly true.
6. Authenticate with device credential fallback.
7. Handle userCanceled and systemCanceled separately.
8. Handle biometricLockout/noBiometricsEnrolled.
9. Test app backgrounding during authentication.
10. Explain why local biometric success is not the same as server login.

================================================================================
*/
