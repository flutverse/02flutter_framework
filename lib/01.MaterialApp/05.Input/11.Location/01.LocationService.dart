import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Position> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception('Location services are disabled');
    }

    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.unableToDetermine) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever ||
        permission == LocationPermission.unableToDetermine) {
      throw Exception('Location permission was not granted');
    }

    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 15),
      ),
    );
  }
}

void main() => runApp(const LocationServicePracticeApp());

class LocationServicePracticeApp extends StatelessWidget {
  const LocationServicePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: LocationServicePracticePage(),
    );
  }
}

class LocationServicePracticePage extends StatefulWidget {
  const LocationServicePracticePage({super.key});

  @override
  State<LocationServicePracticePage> createState() =>
      _LocationServicePracticePageState();
}

class _LocationServicePracticePageState
    extends State<LocationServicePracticePage> {
  final LocationService _locationService = LocationService();

  Position? _position;
  String? _errorMessage;
  bool _isLoading = false;

  Future<void> _getLocation() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final position = await _locationService.getCurrentPosition();

      if (!mounted) return;

      setState(() => _position = position);
    } catch (error) {
      if (!mounted) return;

      setState(() => _errorMessage = error.toString());
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LocationService Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              onPressed: _isLoading ? null : _getLocation,
              icon: const Icon(Icons.my_location),
              label: Text(_isLoading ? 'Getting location...' : 'Get current location'),
            ),
            const SizedBox(height: 16),
            if (_position != null) ...[
              Text('Latitude: ${_position!.latitude}'),
              Text('Longitude: ${_position!.longitude}'),
              Text('Accuracy: ${_position!.accuracy} m'),
            ],
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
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

1. LocationService class UI থেকে location permission ও position retrieval আলাদা করে।
2. isLocationServiceEnabled() device location service enabled কি না check করে।
3. checkPermission() existing permission status দেয়।
4. denied হলে requestPermission() runtime permission request করে।
5. denied/deniedForever হলে location request করা হয় না।
6. getCurrentPosition() LocationSettings অনুযায়ী Position return করে।
7. UI service class call করে; Geolocator static API সরাসরি UI-তে রাখা হয়নি।
8. try/catch loading/error state manage করে।
9. Async result-এর পরে mounted check করা হয়েছে।
10. Position latitude/longitude/accuracy UI-তে দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – LOCATIONSERVICE PATTERN
================================================================================

📌 LocationService কী?
   - Flutter-এর built-in widget বা class নয়; application-level service abstraction।
   - Location permission, device service status ও location retrieval এক জায়গায় রাখে।
   - UI থেকে plugin-specific implementation আলাদা করে।

📌 Responsibility separation:
   1. View: button/loading/error/coordinates display।
   2. LocationService: permission check/request ও location fetch।
   3. Geolocator: platform-specific location API।
   4. Model/Position: latitude, longitude, accuracy ইত্যাদি data।

📌 Important behavior:
   1. Location service enabled কি না আগে check করো।
   2. Permission status check করে প্রয়োজন হলে request করো।
   3. denied ও deniedForever আলাদা behavior।
   4. deniedForever হলে user-কে app settings-এ যাওয়ার নির্দেশ দিতে হতে পারে।
   5. Approximate location permission-ও user grant করতে পারে।
   6. Location request timeout/error handle করো।
   7. Background location-এর জন্য আলাদা permission/configuration ও foreground/background service policy লাগে।
   8. Location is sensitive personal data; প্রয়োজনের বাইরে collect/store/share করো না।
   9. Service class unit test-এ fake/mock implementation দিয়ে test করা যায়।
   10. LocationService API provider-specific package-এর সঙ্গে tightly coupled না রাখলে migration সহজ হয়।

📌 শেখার লক্ষ্য:
   - Service layer-এর responsibility বোঝা।
   - Permission flow ও location retrieval আলাদা করা।
   - UI থেকে plugin call decouple করা।
   - Error, privacy ও lifecycle handling বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LOCATIONSERVICE
================================================================================

📌 Constructor:

LocationService()

📌 Method:

Future<Position> getCurrentPosition()

1. Return type → Future<Position>
   - Current location fix-এর Position object return করে।

2. Service status
   - Geolocator.isLocationServiceEnabled() check করে।

3. Permission
   - Geolocator.checkPermission() ও requestPermission() call করে।

4. Location settings
   - LocationSettings accuracy/timeLimit configure করে।

5. Error
   - Service disabled/permission denied হলে exception throw করে।
   - Platform/timeout error caller handle করে।

📌 LocationService এই lesson-এর custom class; Flutter SDK-এর built-in API নয়।

================================================================================
🇧🇩 4.1 GEOLOCATOR – PERMISSION FLOW
================================================================================

1. Geolocator.isLocationServiceEnabled() → Future<bool>
   - Device location services enabled কি না।

2. Geolocator.checkPermission() → Future<LocationPermission>
   - Current permission status।

3. Geolocator.requestPermission() → Future<LocationPermission>
   - Runtime permission request।

4. LocationPermission.denied
   - Permission দেওয়া হয়নি; request করা যেতে পারে।

5. LocationPermission.deniedForever
   - User permanently deny করেছে; app settings-এ পাঠানো প্রয়োজন হতে পারে।

6. LocationPermission.whileInUse
   - App ব্যবহারকালে location access।

7. LocationPermission.always
   - Background/always location access; platform policy ও extra configuration প্রয়োজন।

8. LocationPermission.unableToDetermine
   - Permission status নির্ধারণ করা যায়নি।

================================================================================
🇧🇩 4.2 LOCATIONSETTINGS – CONFIGURATION
================================================================================

LocationSettings({
  LocationAccuracy accuracy = LocationAccuracy.best,
  int distanceFilter = 0,
  Duration? timeLimit,
})

1. accuracy → LocationAccuracy
   - Desired location accuracy preference।

2. distanceFilter → int
   - Stream updates-এর minimum movement distance in meters।

3. timeLimit → Duration?
   - Current position request timeout।

📌 LocationAccuracy values:
   - lowest
   - low
   - medium
   - high
   - best
   - bestForNavigation

================================================================================
🇧🇩 4.3 POSITION – IMPORTANT PROPERTIES
================================================================================

1. latitude → double
   - Latitude coordinate।

2. longitude → double
   - Longitude coordinate।

3. timestamp → DateTime
   - Location fix timestamp।

4. accuracy → double
   - Horizontal accuracy in meters।

5. altitude → double
   - Altitude meters।

6. altitudeAccuracy → double
   - Altitude accuracy।

7. heading → double
   - Travel direction degrees।

8. headingAccuracy → double
   - Heading accuracy।

9. speed → double
   - Speed meters/second।

10. speedAccuracy → double
    - Speed accuracy।

11. isMocked → bool
    - Platform location mock indicator, যেখানে supported।

================================================================================
🇧🇩 4.4 LOCATIONSERVICE – ERROR HANDLING
================================================================================

1. Service disabled
   - User-কে device location service enable করতে বলো।

2. Permission denied
   - Permission rationale দেখিয়ে request flow retry করো।

3. Permission denied forever
   - Open app settings-এর ব্যবস্থা করো; বারবার permission dialog request করো না।

4. Timeout
   - Retry option বা last known location fallback consider করো।

5. PlatformException
   - Platform/plugin error code ও message inspect করো।

6. Unsupported platform
   - Platform-specific fallback/unsupported message দেখাও।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Geolocator
   - Location plugin static API।

2. Position
   - Current location data model।

3. LocationSettings
   - Location request configuration।

4. LocationPermission
   - Permission status enum।

5. LocationAccuracy
   - Accuracy preference enum।

6. LocationServiceDisabledException
   - Location service unavailable error।

7. PermissionDeniedException
   - Permission-related error।

8. LocationSettings
   - Accuracy/distance/time settings।

9. Stream<Position>
   - Continuous location updates।

10. Geocoding
    - Coordinates/address conversion; separate geocoding package।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Get current position directly

final position = await Geolocator.getCurrentPosition(
  locationSettings: const LocationSettings(
    accuracy: LocationAccuracy.high,
  ),
);

📌 B. Get last known position

final lastPosition = await Geolocator.getLastKnownPosition();

📌 C. Check permission

final permission = await Geolocator.checkPermission();

📌 D. Request permission

final permission = await Geolocator.requestPermission();

📌 E. Open app settings

await Geolocator.openAppSettings();

📌 F. Open location settings

await Geolocator.openLocationSettings();

📌 G. Continuous updates

final stream = Geolocator.getPositionStream(
  locationSettings: const LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10,
  ),
);

📌 H. Distance between points

final meters = Geolocator.distanceBetween(
  startLatitude,
  startLongitude,
  endLatitude,
  endLongitude,
);

📌 I. Platform configuration
   - AndroidManifest.xml-এ ACCESS_COARSE_LOCATION যোগ করো।
   - Precise location দরকার হলে ACCESS_FINE_LOCATION যোগ করো।
   - iOS Info.plist-এ NSLocationWhenInUseUsageDescription যোগ করো।
   - Background location দরকার হলে platform-specific background permission/configuration আলাদাভাবে করো।

📌 J. Privacy
   - Feature-এর জন্য যতটুকু প্রয়োজন ততটুকুই location permission চাও।
   - Background tracking default হিসেবে চালু করো না।
   - Coordinates logs/analytics-এ অপ্রয়োজনে রাখবে না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- LocationService
- Geolocator
- Position
- LocationSettings
- LocationPermission
- LocationAccuracy
- LocationServiceDisabledException
- PermissionDeniedException
- getCurrentPosition
- getLastKnownPosition
- getPositionStream
- distanceBetween
- openAppSettings
- openLocationSettings

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on a location-capable device.
2. Test with location services disabled.
3. Test permission denied and deniedForever states.
4. Display latitude, longitude and accuracy.
5. Add a timeout and retry action.
6. Add getLastKnownPosition fallback.
7. Listen to getPositionStream with distanceFilter.
8. Move Geolocator access behind an abstract service interface.
9. Write unit tests with a fake LocationService.
10. Explain foreground versus background location permission.

================================================================================
*/
