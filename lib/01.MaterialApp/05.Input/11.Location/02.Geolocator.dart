import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';

void main() => runApp(const GeolocatorPracticeApp());

class GeolocatorPracticeApp extends StatelessWidget {
  const GeolocatorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: GeolocatorPracticePage(),
    );
  }
}

class GeolocatorPracticePage extends StatefulWidget {
  const GeolocatorPracticePage({super.key});

  @override
  State<GeolocatorPracticePage> createState() => _GeolocatorPracticePageState();
}

class _GeolocatorPracticePageState extends State<GeolocatorPracticePage> {
  Position? _position;
  String? _errorMessage;
  bool _isLoading = false;

  Future<bool> _ensurePermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!mounted) return false;

    if (!serviceEnabled) {
      setState(() => _errorMessage = 'Enable location services on your device');
      return false;
    }

    var permission = await Geolocator.checkPermission();

    if (!mounted) return false;

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.unableToDetermine) {
      permission = await Geolocator.requestPermission();
      if (!mounted) return false;
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _errorMessage = 'Location permission is permanently denied. Open app settings.';
      });
      return false;
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.unableToDetermine) {
      setState(() => _errorMessage = 'Location permission was not granted');
      return false;
    }

    return true;
  }

  Future<void> _getCurrentPosition() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      if (!await _ensurePermission()) return;

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );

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
      appBar: AppBar(title: const Text('Geolocator Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              onPressed: _isLoading ? null : _getCurrentPosition,
              icon: const Icon(Icons.my_location),
              label: Text(_isLoading ? 'Getting location...' : 'Get current position'),
            ),
            const SizedBox(height: 16),
            if (_position != null) ...[
              Text('Latitude: ${_position!.latitude}'),
              Text('Longitude: ${_position!.longitude}'),
              Text('Accuracy: ${_position!.accuracy.toStringAsFixed(1)} m'),
              Text('Timestamp: ${_position!.timestamp}'),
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

1. Geolocator package platform-specific location API provide করে।
2. isLocationServiceEnabled() device location service check করে।
3. checkPermission()/requestPermission() runtime permission flow handle করে।
4. deniedForever হলে app settings guidance দেখানো হয়েছে।
5. getCurrentPosition() LocationSettings অনুযায়ী current Position return করে।
6. Position থেকে latitude, longitude, accuracy ও timestamp পড়া হয়েছে।
7. timeLimit request timeout configure করে।
8. try/catch platform/permission/timeout errors handle করে।
9. Async result-এর পরে mounted check করা হয়েছে।
10. Loading state duplicate request prevent করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – GEOLOCATOR PLUGIN
================================================================================

📌 Geolocator কী?
   - geolocator external Flutter plugin; platform location services access করে।
   - Current/last-known location, continuous updates, permission checks, distance/bearing calculations দেয়।
   - এটি Widget নয়; static API ও data/configuration classes provide করে।

📌 Important features:
   1. Device location service enabled check।
   2. Runtime permission check/request।
   3. Current position।
   4. Last known position।
   5. Continuous position stream।
   6. Distance and bearing between coordinates।
   7. Location accuracy status।
   8. App/location settings open।
   9. Platform-specific LocationSettings।
   10. Geocoding address lookup আলাদা geocoding package-এর কাজ।

📌 Important:
   - Location permission user control করে; granted মানেই precise location guarantee নয়।
   - Android 12+ approximate permission grant করতে পারে।
   - Background location-এর জন্য separate permission/foreground service requirements আছে।
   - Web-এ secure context (HTTPS/localhost) ও browser permission প্রয়োজন।
   - Location data sensitive; collect/store/share করার আগে clear purpose ও consent নিশ্চিত করো।

📌 শেখার লক্ষ্য:
   - Geolocator static methods বোঝা।
   - Permission/service status handle করা।
   - Current/stream location request করা।
   - Platform-specific settings ও privacy requirements বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GEOLOCATOR
================================================================================

📌 Package:

geolocator: ^14.1.2

📌 Import:

import 'package:geolocator/geolocator.dart';

📌 Important static methods:

1. isLocationServiceEnabled() → Future<bool>
   - Device location service enabled কি না।

2. checkPermission() → Future<LocationPermission>
   - Current permission status।

3. requestPermission() → Future<LocationPermission>
   - Runtime location permission request।

4. getCurrentPosition({LocationSettings? locationSettings})
   → Future<Position>
   - Current device position request।

5. getLastKnownPosition({...}) → Future<Position?>
   - Last known cached position; null হতে পারে।

6. getPositionStream({LocationSettings? locationSettings})
   → Stream<Position>
   - Continuous position updates।

7. getLocationAccuracy() → Future<LocationAccuracyStatus>
   - Granted accuracy full/reduced কি না।

8. distanceBetween(
     double startLatitude,
     double startLongitude,
     double endLatitude,
     double endLongitude,
   ) → double
   - দুই coordinate-এর distance meters-এ।

9. bearingBetween(
     double startLatitude,
     double startLongitude,
     double endLatitude,
     double endLongitude,
   ) → double
   - দুই coordinate-এর bearing degrees-এ।

10. openAppSettings() → Future<bool>
    - App settings open করে।

11. openLocationSettings() → Future<bool>
    - Device location settings open করে।

📌 Note:
   - Geolocator 13+ এ deprecated desiredAccuracy/forceAndroidLocationManager/timeLimit
     arguments-এর পরিবর্তে LocationSettings ব্যবহার করো।
   - Geocoding APIs এই package-এর অংশ নয়।

================================================================================
🇧🇩 4.1 LOCATIONPERMISSION – ENUM
================================================================================

1. LocationPermission.denied
   - Permission not granted; request করা যায়।

2. LocationPermission.deniedForever
   - User permanently deny করেছে।

3. LocationPermission.whileInUse
   - App ব্যবহারকালে location access।

4. LocationPermission.always
   - Always/background permission।

5. LocationPermission.unableToDetermine
   - Permission status নির্ধারণ করা যায়নি।

================================================================================
🇧🇩 4.2 LOCATIONACCURACY – ENUM
================================================================================

1. LocationAccuracy.lowest
   - Lowest accuracy preference।

2. LocationAccuracy.low
   - Low accuracy।

3. LocationAccuracy.medium
   - Medium accuracy।

4. LocationAccuracy.high
   - High accuracy।

5. LocationAccuracy.best
   - Best available accuracy।

6. LocationAccuracy.bestForNavigation
   - Navigation use case-এর জন্য best accuracy preference।

📌 Requested accuracy hardware/network capability ও permission-এর উপর নির্ভরশীল।

================================================================================
🇧🇩 4.3 LOCATIONSETTINGS – BASE CONFIGURATION
================================================================================

LocationSettings({
  LocationAccuracy accuracy = LocationAccuracy.best,
  int distanceFilter = 0,
  Duration? timeLimit,
})

1. accuracy → LocationAccuracy
   - Desired accuracy preference।

2. distanceFilter → int
   - Stream update-এর minimum movement distance in meters।

3. timeLimit → Duration?
   - Current position request timeout।

📌 Platform-specific subclasses:

1. AndroidSettings
   - intervalDuration, forceLocationManager, foregroundNotificationConfig ইত্যাদি।

2. AppleSettings
   - activityType, pauseLocationUpdatesAutomatically, showBackgroundLocationIndicator ইত্যাদি।

3. WebSettings
   - maximumAge, timeout, enableHighAccuracy ইত্যাদি।

================================================================================
🇧🇩 4.4 POSITION – IMPORTANT PROPERTIES
================================================================================

1. latitude → double
2. longitude → double
3. timestamp → DateTime
4. accuracy → double
5. altitude → double
6. altitudeAccuracy → double
7. heading → double
8. headingAccuracy → double
9. speed → double
10. speedAccuracy → double
11. isMocked → bool

📌 accuracy/altitudeAccuracy meters-এ; heading degrees-এ; speed meters/second-এ।

================================================================================
🇧🇩 4.5 LOCATIONACCURACYSTATUS – ENUM
================================================================================

1. LocationAccuracyStatus.precise
   - Full/precise location access।

2. LocationAccuracyStatus.reduced
   - Approximate/reduced accuracy access।

📌 Android 12+ এবং iOS-এ user approximate location grant করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Geolocator
   - Plugin static API।

2. Position
   - Coordinate/accuracy result model।

3. LocationSettings
   - Base request settings।

4. AndroidSettings
   - Android-specific location settings।

5. AppleSettings
   - iOS/macOS-specific location settings।

6. WebSettings
   - Browser geolocation settings।

7. LocationPermission
   - Permission status enum।

8. LocationAccuracy
   - Accuracy preference enum।

9. LocationAccuracyStatus
   - Precise/reduced status enum।

10. LocationService
    - Application-level service wrapper।

11. Geocoding
    - Coordinates/address conversion; separate package।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Current position

final position = await Geolocator.getCurrentPosition(
  locationSettings: const LocationSettings(
    accuracy: LocationAccuracy.high,
  ),
);

📌 B. Last known position

final position = await Geolocator.getLastKnownPosition();

📌 C. Continuous location stream

final subscription = Geolocator.getPositionStream(
  locationSettings: const LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10,
  ),
).listen((position) {
  debugPrint('${position.latitude}, ${position.longitude}');
});

// Later:
await subscription.cancel();

📌 D. Calculate distance

final meters = Geolocator.distanceBetween(
  startLatitude,
  startLongitude,
  endLatitude,
  endLongitude,
);

📌 E. Calculate bearing

final bearing = Geolocator.bearingBetween(
  startLatitude,
  startLongitude,
  endLatitude,
  endLongitude,
);

📌 F. Check precise/reduced accuracy

final accuracyStatus = await Geolocator.getLocationAccuracy();

📌 G. Open settings

await Geolocator.openAppSettings();
await Geolocator.openLocationSettings();

📌 H. Android permissions
   - ACCESS_COARSE_LOCATION for approximate location।
   - ACCESS_FINE_LOCATION only when precise location is needed।
   - Android 12+ approximate and precise permission together request করো।
   - Background location/foreground service separate requirements।

📌 I. iOS/macOS permissions
   - Info.plist-এ NSLocationWhenInUseUsageDescription যোগ করো।
   - Background tracking-এর জন্য UIBackgroundModes location ও permission requirements যাচাই করো।

📌 J. Web permissions
   - HTTPS/localhost secure context দরকার।
   - Browser location permission handle করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- Geolocator
- Position
- LocationSettings
- AndroidSettings
- AppleSettings
- WebSettings
- LocationPermission
- LocationAccuracy
- LocationAccuracyStatus
- LocationServiceDisabledException
- PermissionDeniedException
- getCurrentPosition
- getLastKnownPosition
- getPositionStream
- distanceBetween
- bearingBetween
- openAppSettings
- openLocationSettings

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and request current location.
2. Test service disabled and permission denied cases.
3. Compare approximate and precise permission.
4. Retrieve last known location.
5. Listen to position stream and cancel subscription.
6. Change LocationAccuracy and distanceFilter.
7. Calculate distance between two coordinates.
8. Calculate bearing between two coordinates.
9. Check LocationAccuracyStatus.
10. Explain why background location needs additional permission/configuration.

================================================================================
*/
