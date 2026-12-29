import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// flutter pub add audioplayers
// Add this asset path to pubspec.yaml:
// flutter:
//   assets:
//     - assets/audio/sample.mp3
//
// AssetSource uses the default assets/ prefix, so the source below is
// AssetSource('audio/sample.mp3').

void main() {
  runApp(const MaterialApp(home: AudioPage()));
}

class AudioPage extends StatefulWidget {
  const AudioPage({super.key});

  @override
  State<AudioPage> createState() => _AudioPageState();
}

class _AudioPageState extends State<AudioPage> {
  final AudioPlayer player = AudioPlayer();
  bool _isBusy = false;
  String? _errorMessage;

  Future<void> toggleAudio() async {
    if (_isBusy) return;

    setState(() {
      _isBusy = true;
      _errorMessage = null;
    });

    try {
      if (player.state == PlayerState.playing) {
        await player.pause();
      } else {
        await player.play(AssetSource('audio/sample.mp3'));
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Audio error: $error');
    } finally {
      if (mounted) {
        setState(() => _isBusy = false);
      }
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('AudioPlayer')),
        body: Center(
          child: StreamBuilder<PlayerState>(
            stream: player.onPlayerStateChanged,
            initialData: player.state,
            builder: (context, snapshot) {
              final state = snapshot.data ?? PlayerState.stopped;
              final isPlaying = state == PlayerState.playing;

              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    iconSize: 70,
                    color: Colors.blue,
                    icon: Icon(
                      isPlaying
                          ? Icons.pause_circle
                          : Icons.play_circle,
                    ),
                    onPressed: _isBusy ? null : toggleAudio,
                  ),
                  if (_isBusy) const CircularProgressIndicator(),
                  if (_errorMessage != null)
                    Text(
                      _errorMessage!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                  Text('State: ${state.name}'),
                ],
              );
            },
          ),
        ),
      );
}
/*

================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: AudioPlayer)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ StreamBuilder ➔ IconButton

📌 AudioPlayer-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Audio File Play করা।
   - Audio Pause, Resume এবং Stop করা।
   - Audio Playback নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - AudioPlayer(): Player তৈরি করা।
   - play(Source): সোর্স চালু করা (AssetSource, UrlSource, DeviceFileSource, BytesSource)।
   - seek(Duration): পজিশন পরিবর্তন।
   - setVolume(double 0.0-1.0): ভলিউম।
   - setPlaybackRate(double): স্পিড।
   - setReleaseMode(ReleaseMode): রিলিজ মোড।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Audio Playback
   - Pause / Resume
   - Stop
   - Seek
   - Volume Control
   - Playback State Stream

4. Child Relationship:
   - AudioPlayer কোনো Flutter Widget নয়।
   - এটি audioplayers Package-এর একটি Class।
   - UI তৈরি করতে IconButton, Slider এবং Text ব্যবহার করা হয়।

5. State Management:
   - AudioPlayer নিজে Flutter StatefulWidget নয়।
   - StatefulWidget UI state পরিচালনা করে।
   - onPlayerStateChanged Stream থেকে playback state পাওয়া যায়।
   - StreamBuilder ব্যবহার করলে আলাদা StreamSubscription তৈরি বা dispose করতে হয় না।

6. গুরুত্বপূর্ণ বিষয়:
   - AudioPlayer() দিয়ে Player তৈরি হয়।
   - AssetSource() দিয়ে Local Asset Audio Load হয়।
   - UrlSource() দিয়ে Network Audio Load হয়।
   - dispose() দিয়ে Player Resource Release করতে হয়।
   - Playback শেষ হলে player state completed হয়; StreamBuilder সেই state অনুযায়ী UI আপডেট করে।
   - play() ব্যর্থ হলে Future থেকে error throw হতে পারে; try/catch দিয়ে handle করুন।

📌 শেখার লক্ষ্য (Learning Objectives):
   - AudioPlayer তৈরি করা।
   - Audio Play এবং Pause করা।
   - Audio Source ব্যবহার করা।
   - Playback State Stream দিয়ে UI আপডেট করা।
   - Audio error handle করা।

================================================================================
🇧🇩 3. AUDIOPLAYER – CONSTRUCTOR AND COMMON PROPERTIES
================================================================================

// AudioPlayer (from package:audioplayers)
// Note: AudioPlayer is not a Flutter widget; it is a controller class.

AudioPlayer(
  // playerId
  // Type: String?
  // Default: null (a unique ID is generated automatically)
  playerId: null,
);

// Common properties:
player.state;                 // PlayerState
player.source;                // Source?
player.onPlayerStateChanged;  // Stream<PlayerState>
player.onPositionChanged;     // Stream<Duration>
player.onDurationChanged;     // Stream<Duration>
player.onPlayerComplete;      // Stream<void>
player.onLog;                 // Stream<String>
player.onSeekComplete;        // Stream<void>

// Note: There is no player.onError property in audioplayers 6.8.1.
// Stream errors can be handled with listen(..., onError: ...), or
// asynchronous method failures can be handled with try/catch.

// Common methods:
await player.play(AssetSource('audio/sample.mp3'));
await player.play(UrlSource('https://example.com/audio.mp3'));
await player.pause();
await player.resume();
await player.stop();
await player.release();
await player.seek(const Duration(seconds: 10));
await player.setVolume(0.5);
await player.setPlaybackRate(1.5);
await player.setReleaseMode(ReleaseMode.loop);
await player.dispose();


================================================================================
🇧🇩 4. SOURCE & PLAYERSTATE – COMMON VALUES
================================================================================

// Source (sealed class)
AssetSource('audio/sample.mp3');                  // from assets
UrlSource('https://example.com/audio.mp3');        // from network URL
DeviceFileSource('/path/to/file.mp3');             // from device file
BytesSource(Uint8List bytes);                      // from bytes in memory
// For BytesSource, import dart:typed_data when declaring Uint8List.

// PlayerState (enum)
// Values: stopped, playing, paused, completed, disposed

// ReleaseMode (enum)
// Values: release (default), loop, stop


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Network Audio

await player.play(
  UrlSource('https://example.com/audio.mp3'),
);

📌 B. Pause and Resume

await player.pause();
await player.resume();

📌 C. Stop Audio

await player.stop();

📌 D. Change Volume

await player.setVolume(0.7);

📌 E. Change Playback Position

await player.seek(
  const Duration(seconds: 30),
);

📌 F. Playback State

player.onPlayerStateChanged.listen(
  (state) {
    print(state);
  },
  onError: (Object error, StackTrace stackTrace) {
    print('Playback stream error: $error');
  },
);

// If you keep the StreamSubscription returned by listen(), cancel it
// in dispose() or when the listener is no longer needed.

📌 G. Important Related Widgets:
   - AudioPlayer (not a widget, controller class)
   - IconButton
   - Slider
   - LinearProgressIndicator
   - StreamBuilder
   - Row
   - Column

📌 H. Practice Tasks:
   1. Play an Asset Audio File.
   2. Play a Network Audio File.
   3. Implement Play and Pause.
   4. Implement Stop.
   5. Create a Volume Slider.
   6. Display Current Audio Position.
   7. Create an Audio Progress Slider.
   8. Detect Audio Completion.

================================================================================
*/