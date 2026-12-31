import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

void main() => runApp(const AudioRecorderPracticeApp());

class AudioRecorderPracticeApp extends StatelessWidget {
  const AudioRecorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: AudioRecorderPracticePage(),
    );
  }
}

class AudioRecorderPracticePage extends StatefulWidget {
  const AudioRecorderPracticePage({super.key});

  @override
  State<AudioRecorderPracticePage> createState() =>
      _AudioRecorderPracticePageState();
}

class _AudioRecorderPracticePageState extends State<AudioRecorderPracticePage> {
  final AudioRecorder _recorder = AudioRecorder();

  StreamSubscription<Amplitude>? _amplitudeSubscription;

  bool _isRecording = false;
  bool _isPaused = false;
  String? _recordingPath;
  String? _errorMessage;
  double? _amplitude;

  Future<void> _startRecording() async {
    setState(() => _errorMessage = null);

    try {
      if (!await _recorder.hasPermission()) {
        throw Exception('Microphone permission was not granted');
      }

      final path = kIsWeb
          ? ''
          : '${(await getTemporaryDirectory()).path}/voice-recording.m4a';

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 128000,
          sampleRate: 44100,
          numChannels: 1,
        ),
        path: path,
      );

      await _amplitudeSubscription?.cancel();
      _amplitudeSubscription = _recorder
          .onAmplitudeChanged(const Duration(milliseconds: 200))
          .listen((amplitude) {
        if (!mounted) return;
        setState(() => _amplitude = amplitude.current);
      });

      if (!mounted) return;

      setState(() {
        _isRecording = true;
        _isPaused = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  Future<void> _pauseRecording() async {
    try {
      await _recorder.pause();
      if (!mounted) return;
      setState(() => _isPaused = true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  Future<void> _resumeRecording() async {
    try {
      await _recorder.resume();
      if (!mounted) return;
      setState(() => _isPaused = false);
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _recorder.stop();
      await _amplitudeSubscription?.cancel();

      if (!mounted) return;

      setState(() {
        _recordingPath = path;
        _isRecording = false;
        _isPaused = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = error.toString());
    }
  }

  @override
  void dispose() {
    _amplitudeSubscription?.cancel();
    _recorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AudioRecorder Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _isRecording
                  ? (_isPaused ? 'Recording paused' : 'Recording...')
                  : 'Recorder stopped',
            ),
            const SizedBox(height: 12),
            if (_amplitude != null)
              Text('Amplitude: ${_amplitude!.toStringAsFixed(1)} dB'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(
                  onPressed: _isRecording ? null : _startRecording,
                  child: const Text('Start'),
                ),
                OutlinedButton(
                  onPressed: !_isRecording || _isPaused
                      ? null
                      : _pauseRecording,
                  child: const Text('Pause'),
                ),
                OutlinedButton(
                  onPressed: !_isRecording || !_isPaused
                      ? null
                      : _resumeRecording,
                  child: const Text('Resume'),
                ),
                TextButton(
                  onPressed: _isRecording ? _stopRecording : null,
                  child: const Text('Stop'),
                ),
              ],
            ),
            if (_recordingPath != null) ...[
              const SizedBox(height: 16),
              SelectableText('Recording path/result: $_recordingPath'),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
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

1. AudioRecorder instance audio capture manage করে।
2. hasPermission() microphone permission check/request করে।
3. RecordConfig encoder/bitrate/sample rate/channel configure করে।
4. start(config, path) recording শুরু করে।
5. onAmplitudeChanged() microphone sound level stream দেয়।
6. pause()/resume() recording pause/resume করে।
7. stop() recording stop করে output path return করে।
8. StreamSubscription cancel করলে amplitude listener বন্ধ হয়।
9. dispose() recorder native resources release করে।
10. kIsWeb check করে Web-এ path_provider/dart:io path ব্যবহার এড়ানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – AUDIO RECORDER
================================================================================

📌 AudioRecorder কী?
   - record external Flutter package-এর AudioRecorder class।
   - Microphone input capture করে audio file অথবা audio stream তৈরি করে।
   - এটি Widget নয়; stateful recording service/controller object।

📌 Important behavior:
   1. AudioRecorder instance create করে permission check করো।
   2. start() করার আগে microphone permission প্রয়োজন।
   3. RecordConfig encoder/sample rate/bitrate/channel configure করে।
   4. start() একবারে একটি active recording session শুরু করে।
   5. pause/resume supported platform-এ recording control করে।
   6. stop() recording বন্ধ করে output path return করে।
   7. cancel() stop-এর মতো file finalize না করে current recording discard করতে পারে, package version অনুযায়ী।
   8. onAmplitudeChanged() audio amplitude stream দেয়।
   9. AudioRecorder.dispose() resources release করে।
   10. Web recording browser MediaRecorder support ও MIME/encoder compatibility-এর উপর নির্ভর করে।

📌 শেখার লক্ষ্য:
   - AudioRecorder permission/start/stop flow বোঝা।
   - RecordConfig configure করা।
   - Pause/resume ও amplitude stream ব্যবহার করা।
   - Native/Web storage differences বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – AUDIORECORDER
================================================================================

📌 Package:

record: ^6.2.1

📌 Import:

import 'package:record/record.dart';

📌 Constructor:

AudioRecorder()

📌 Important methods:

1. hasPermission() → Future<bool>
   - Microphone permission আছে কি না check/request করে।

2. start(RecordConfig config, {required String path}) → Future<void>
   - Audio recording শুরু করে।

3. startStream(RecordConfig config) → Future<Stream<Uint8List>>
   - Audio data stream হিসেবে capture করে।

4. stop() → Future<String?>
   - Recording stop করে output file path return করে।

5. cancel() → Future<void>
   - Current recording cancel করে।

6. pause() → Future<void>
   - Recording pause করে।

7. resume() → Future<void>
   - Paused recording resume করে।

8. isRecording() → Future<bool>
   - Recording চলছে কি না।

9. isPaused() → Future<bool>
   - Recording paused কি না।

10. getAmplitude() → Future<Amplitude>
    - Current audio amplitude।

11. onAmplitudeChanged(Duration interval) → Stream<Amplitude>
    - Periodic amplitude updates।

12. onStateChanged() → Stream<RecordState>
    - Recorder state changes।

13. listInputDevices() → Future<List<InputDevice>>
    - Available audio input devices।

14. isEncoderSupported(AudioEncoder encoder) → Future<bool>
    - Encoder supported কি না।

15. dispose() → Future<void>
    - Recorder resources release করে।

================================================================================
🇧🇩 4.1 RECORDCONFIG – RECORDING CONFIGURATION
================================================================================

RecordConfig({
  AudioEncoder encoder = AudioEncoder.aacLc,
  int bitRate = 128000,
  int sampleRate = 44100,
  int numChannels = 2,
  bool autoGain = false,
  bool echoCancel = false,
  bool noiseSuppress = false,
  AndroidRecordConfig androidConfig = const AndroidRecordConfig(),
  IosRecordConfig iosConfig = const IosRecordConfig(),
  ...
})

1. encoder → AudioEncoder
   - Output audio format/codec।

2. bitRate → int
   - Audio bitrate bits/second।

3. sampleRate → int
   - Audio samples per second।

4. numChannels → int
   - Audio channel count; mono=1, stereo=2।

5. autoGain → bool
   - Automatic gain control preference।

6. echoCancel → bool
   - Echo cancellation preference।

7. noiseSuppress → bool
   - Noise suppression preference।

8. androidConfig/iosConfig
   - Platform-specific recording configuration।

================================================================================
🇧🇩 4.2 AUDIOENCODER – ENUM
================================================================================

Common AudioEncoder values:

1. AudioEncoder.aacLc
   - AAC Low Complexity।

2. AudioEncoder.aacEld
   - AAC Enhanced Low Delay।

3. AudioEncoder.aacHe
   - AAC High Efficiency।

4. AudioEncoder.amrNb
   - AMR Narrow Band।

5. AudioEncoder.amrWb
   - AMR Wide Band।

6. AudioEncoder.opus
   - Opus codec।

7. AudioEncoder.wav
   - WAV container/PCM audio।

8. AudioEncoder.flac
   - FLAC lossless audio।

9. AudioEncoder.pcm16bits
   - 16-bit PCM।

10. AudioEncoder.pcm8bits
    - 8-bit PCM।

📌 Encoder support platform/OS অনুযায়ী ভিন্ন; isEncoderSupported() দিয়ে check করো।

================================================================================
🇧🇩 4.3 AMPLITUDE – IMPORTANT PROPERTIES
================================================================================

1. current → double
   - Current amplitude in decibels (dB)।

2. max → double
   - Maximum amplitude in decibels (dB)।

📌 Amplitude dB value সাধারণত negative হতে পারে; UI meter-এর জন্য normalize করো।

================================================================================
🇧🇩 4.4 RECORDSTATE / INPUTDEVICE
================================================================================

📌 RecordState:
1. RecordState.record
   - Recording চলছে।
2. RecordState.pause
   - Recording paused।
3. RecordState.stop
   - Recording stopped।

📌 InputDevice:
1. id → String
   - Audio input device identifier।
2. label → String
   - Human-readable device label।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. AudioRecorder
   - Audio recording controller।

2. RecordConfig
   - Audio recording options।

3. AudioEncoder
   - Audio codec enum।

4. Amplitude
   - Audio amplitude result।

5. RecordState
   - Recorder state enum।

6. InputDevice
   - Microphone/audio input device data।

7. AndroidRecordConfig
   - Android-specific recording config।

8. IosRecordConfig
   - iOS-specific recording config।

9. Stream<Uint8List>
   - Live audio bytes stream।

10. path_provider
    - Native app storage directory provider।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Check permission

final hasPermission = await recorder.hasPermission();

📌 B. Start recording

await recorder.start(
  const RecordConfig(encoder: AudioEncoder.aacLc),
  path: outputPath,
);

📌 C. Pause/resume

await recorder.pause();
await recorder.resume();

📌 D. Stop

final path = await recorder.stop();

📌 E. Cancel

await recorder.cancel();

📌 F. Amplitude stream

final subscription = recorder
    .onAmplitudeChanged(const Duration(milliseconds: 200))
    .listen((amplitude) {
  debugPrint('${amplitude.current} dB');
});

await subscription.cancel();

📌 G. Audio stream

final audioStream = await recorder.startStream(
  const RecordConfig(encoder: AudioEncoder.pcm16bits),
);

📌 H. Platform configuration
   - AndroidManifest.xml-এ android.permission.RECORD_AUDIO যোগ করো।
   - iOS Info.plist-এ NSMicrophoneUsageDescription যোগ করো।
   - macOS Info.plist/entitlements-এ microphone permission configure করো।
   - Web browser microphone permission ও secure context প্রয়োজন।

📌 I. Storage
   - Native file path-এর জন্য getTemporaryDirectory()/getApplicationDocumentsDirectory() ব্যবহার করো।
   - Web-এ path_provider/dart:io path use করো না; browser recording output handling আলাদা।

📌 J. Privacy
   - Recording শুরু হওয়ার আগে user-কে clear indication দাও।
   - Permission ছাড়া/ব্যবহারকারীকে না জানিয়ে audio capture করো না।
   - Recording files secure storage-এ রাখো; retention policy define করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIS
================================================================================

- AudioRecorder
- RecordConfig
- AudioEncoder
- Amplitude
- RecordState
- InputDevice
- AndroidRecordConfig
- IosRecordConfig
- Stream<Uint8List>
- StreamSubscription
- getTemporaryDirectory
- Uint8List

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and grant microphone permission.
2. Start and stop an audio recording.
3. Pause and resume recording.
4. Display live amplitude values.
5. Select a different AudioEncoder.
6. Check encoder support before recording.
7. List available input devices.
8. Record audio using startStream().
9. Save recording to application documents directory.
10. Explain the difference between stop() and cancel().

================================================================================
*/
