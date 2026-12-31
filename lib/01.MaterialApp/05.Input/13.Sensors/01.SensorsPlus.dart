import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sensors_plus/sensors_plus.dart';

void main() => runApp(const SensorsPlusPracticeApp());

class SensorsPlusPracticeApp extends StatelessWidget {
  const SensorsPlusPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: SensorsPlusPracticePage(),
    );
  }
}

class SensorsPlusPracticePage extends StatefulWidget {
  const SensorsPlusPracticePage({super.key});

  @override
  State<SensorsPlusPracticePage> createState() =>
      _SensorsPlusPracticePageState();
}

class _SensorsPlusPracticePageState extends State<SensorsPlusPracticePage> {
  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;
  StreamSubscription<GyroscopeEvent>? _gyroscopeSubscription;

  AccelerometerEvent? _accelerometer;
  GyroscopeEvent? _gyroscope;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _startSensorStreams();
  }

  void _startSensorStreams() {
    _accelerometerSubscription = accelerometerEventStream(
      samplingPeriod: SensorInterval.normalInterval,
    ).listen(
      (event) {
        if (!mounted) return;
        setState(() => _accelerometer = event);
      },
      onError: (error) {
        if (!mounted) return;
        setState(() => _errorMessage = 'Accelerometer: $error');
      },
      cancelOnError: true,
    );

    _gyroscopeSubscription = gyroscopeEventStream(
      samplingPeriod: SensorInterval.normalInterval,
    ).listen(
      (event) {
        if (!mounted) return;
        setState(() => _gyroscope = event);
      },
      onError: (error) {
        if (!mounted) return;
        setState(() => _errorMessage = 'Gyroscope: $error');
      },
      cancelOnError: true,
    );
  }

  @override
  void dispose() {
    unawaited(_accelerometerSubscription?.cancel());
    unawaited(_gyroscopeSubscription?.cancel());
    super.dispose();
  }

  Widget _sensorCard(String title, double? x, double? y, double? z) {
    String value(double? number) => number?.toStringAsFixed(2) ?? 'Waiting...';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('X: ${value(x)}'),
            Text('Y: ${value(y)}'),
            Text('Z: ${value(z)}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SensorsPlus Practice')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sensorCard(
            'Accelerometer (m/s²)',
            _accelerometer?.x,
            _accelerometer?.y,
            _accelerometer?.z,
          ),
          _sensorCard(
            'Gyroscope (rad/s)',
            _gyroscope?.x,
            _gyroscope?.y,
            _gyroscope?.z,
          ),
          if (_errorMessage != null)
            Text(
              _errorMessage!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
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

1. sensors_plus plugin hardware sensor event streams provide করে।
2. accelerometerEventStream() acceleration updates দেয়।
3. gyroscopeEventStream() rotation-rate updates দেয়।
4. samplingPeriod SensorInterval.normalInterval দিয়ে set করা হয়েছে।
5. listen() stream event পেলে callback execute করে।
6. Event-এর x/y/z তিন axis-এর measurement দেয়।
7. StreamSubscription event listening lifecycle control করে।
8. onError unsupported/missing sensor error handle করে।
9. dispose()-এ সব subscriptions cancel করা হয়েছে।
10. setState() নতুন sensor values UI-তে update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SENSORS_PLUS
================================================================================

📌 sensors_plus কী?
   - Flutter plugin; device accelerometer, user accelerometer, gyroscope, magnetometer ও barometer data streams দেয়।
   - এটি Widget নয়; top-level stream functions ও event data classes provide করে।

📌 Sensor concepts:
   1. Accelerometer: gravity-সহ device acceleration; m/s²।
   2. UserAccelerometer: gravity বাদ দেওয়া acceleration; m/s²।
   3. Gyroscope: angular velocity/rotation rate; rad/s।
   4. Magnetometer: surrounding magnetic field; microtesla (µT)।
   5. Barometer: atmospheric pressure; hPa।

📌 Important behavior:
   1. Streams broadcast; একাধিক listener subscribe করতে পারে।
   2. StreamSubscription cancel না করলে unnecessary sensor updates চলতে থাকে।
   3. Sensor hardware সব device-এ available নয়।
   4. onError callback handle করা উচিত।
   5. samplingPeriod Android-এ exact guarantee নয়; hardware/OS অনুযায়ী interval ভিন্ন হতে পারে।
   6. Web-এ sampling period configure করা যায় না; requested period ignored হয়।
   7. Magnetometer ও barometer Web-এ supported নয়।
   8. Sensors continuously high frequency updates দিতে পারে; UI setState rate limit/throttle করো।
   9. Accelerometer includes gravity; UserAccelerometer filters gravity.
   10. Sensor values noisy; production use-এ filtering/calibration প্রয়োজন হতে পারে।

📌 Platform support (7.1.1):
   - Android, iOS, Web।
   - macOS, Linux, Windows support নেই।
   - Web: magnetometer ও barometer unsupported।

📌 শেখার লক্ষ্য:
   - Sensor stream subscribe/cancel করা।
   - Accelerometer ও gyroscope event properties বোঝা।
   - Sampling period ও error handling করা।
   - Sensor units/platform limitations বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SENSORS_PLUS
================================================================================

📌 Package:

sensors_plus: ^7.1.1

📌 Import:

import 'package:sensors_plus/sensors_plus.dart';

📌 Sensor stream functions:

1. accelerometerEventStream({
     Duration samplingPeriod = SensorInterval.normalInterval,
   }) → Stream<AccelerometerEvent>
   - Gravity-সহ acceleration stream।

2. userAccelerometerEventStream({
     Duration samplingPeriod = SensorInterval.normalInterval,
   }) → Stream<UserAccelerometerEvent>
   - Gravity বাদ দেওয়া acceleration stream।

3. gyroscopeEventStream({
     Duration samplingPeriod = SensorInterval.normalInterval,
   }) → Stream<GyroscopeEvent>
   - Rotation rate stream।

4. magnetometerEventStream({
     Duration samplingPeriod = SensorInterval.normalInterval,
   }) → Stream<MagnetometerEvent>
   - Magnetic field stream।

5. barometerEventStream({
     Duration samplingPeriod = SensorInterval.normalInterval,
   }) → Stream<BarometerEvent>
   - Atmospheric pressure stream।

📌 Deprecated getters:
   - accelerometerEvents
   - userAccelerometerEvents
   - gyroscopeEvents
   - magnetometerEvents
   - New code-এ eventStream() functions ব্যবহার করো।

================================================================================
🇧🇩 4.1 ACCELEROMETEREVENT – IMPORTANT PROPERTIES
================================================================================

1. x → double
   - X-axis acceleration, m/s²; gravity included।

2. y → double
   - Y-axis acceleration, m/s²; gravity included।

3. z → double
   - Z-axis acceleration, m/s²; gravity included।

4. timestamp → DateTime
   - Sensor event timestamp।

================================================================================
🇧🇩 4.2 USERACCELEROMETEREVENT – IMPORTANT PROPERTIES
================================================================================

1. x → double
   - X-axis acceleration, gravity filtered।

2. y → double
   - Y-axis acceleration, gravity filtered।

3. z → double
   - Z-axis acceleration, gravity filtered।

4. timestamp → DateTime
   - Sensor event timestamp।

================================================================================
🇧🇩 4.3 GYROSCOPEEVENT / MAGNETOMETEREVENT
================================================================================

📌 GyroscopeEvent:

1. x → double
   - X-axis angular velocity; rad/s।

2. y → double
   - Y-axis angular velocity; rad/s।

3. z → double
   - Z-axis angular velocity; rad/s।

4. timestamp → DateTime
   - Event timestamp।

📌 MagnetometerEvent:

1. x → double
   - X-axis magnetic field; µT।

2. y → double
   - Y-axis magnetic field; µT।

3. z → double
   - Z-axis magnetic field; µT।

4. timestamp → DateTime
   - Event timestamp।

================================================================================
🇧🇩 4.4 BAROMETEREVENT / SENSORINTERVAL
================================================================================

📌 BarometerEvent:

1. pressure → double
   - Atmospheric pressure in hectopascals (hPa)。

2. timestamp → DateTime
   - Event timestamp।

📌 SensorInterval constants:

1. SensorInterval.fastestInterval
   - Fastest requested update interval।

2. SensorInterval.gameInterval
   - Game-oriented interval।

3. SensorInterval.uiInterval
   - UI-oriented interval।

4. SensorInterval.normalInterval
   - Normal/default interval।

📌 Android hardware/OS sampling rate guarantee করে না।
📌 Web samplingPeriod setting ignore করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. AccelerometerEvent
   - Gravity-included acceleration data।

2. UserAccelerometerEvent
   - Gravity-filtered acceleration data।

3. GyroscopeEvent
   - Rotation-rate data।

4. MagnetometerEvent
   - Magnetic-field data।

5. BarometerEvent
   - Atmospheric pressure data।

6. SensorInterval
   - Sampling period constants।

7. Sensors
   - Sensor stream implementation singleton।

8. SensorsPlatform
   - Platform interface।

9. Stream<T>
   - Sensor event stream।

10. StreamSubscription<T>
    - Stream listener lifecycle controller।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. User accelerometer

final subscription = userAccelerometerEventStream().listen((event) {
  debugPrint('${event.x}, ${event.y}, ${event.z}');
});

📌 B. Magnetometer

final subscription = magnetometerEventStream().listen((event) {
  debugPrint('Magnetic field: ${event.x}, ${event.y}, ${event.z}');
});

📌 C. Barometer

final subscription = barometerEventStream().listen((event) {
  debugPrint('Pressure: ${event.pressure} hPa');
});

📌 D. Custom sampling period

final subscription = accelerometerEventStream(
  samplingPeriod: const Duration(milliseconds: 100),
).listen(onAccelerometerEvent);

📌 E. Error handling

accelerometerEventStream().listen(
  onEvent,
  onError: (error) {
    // Sensor unavailable or platform error.
  },
  cancelOnError: true,
);

📌 F. Cancel subscription

await subscription.cancel();

📌 G. Sensor smoothing
   - Moving average/low-pass filter ব্যবহার করে jitter reduce করো।
   - Raw sensor values সরাসরি navigation/medical decisions-এ ব্যবহার করো না।

📌 H. iOS configuration
   - Info.plist-এ NSMotionUsageDescription key যোগ করো।
   - Barometer access-এর জন্য plugin requirement follow করো।

📌 I. Performance
   - High-frequency sensor stream-এ প্রতি event-এ expensive rebuild করো না।
   - Sampling period, throttle/debounce ও selective UI updates বিবেচনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- accelerometerEventStream
- userAccelerometerEventStream
- gyroscopeEventStream
- magnetometerEventStream
- barometerEventStream
- AccelerometerEvent
- UserAccelerometerEvent
- GyroscopeEvent
- MagnetometerEvent
- BarometerEvent
- SensorInterval
- Sensors
- SensorsPlatform
- StreamSubscription

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example on a sensor-capable Android/iOS device.
2. Rotate and tilt the device; observe accelerometer values.
3. Compare AccelerometerEvent and UserAccelerometerEvent.
4. Rotate the device and observe gyroscope values.
5. Read magnetometer values where supported.
6. Read barometer pressure where supported.
7. Change samplingPeriod.
8. Handle missing sensor errors.
9. Cancel all subscriptions when the page is disposed.
10. Explain why sensor streams should be throttled before expensive UI updates.

================================================================================
*/
