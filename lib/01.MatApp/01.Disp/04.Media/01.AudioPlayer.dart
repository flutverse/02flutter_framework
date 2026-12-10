import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// flutter pub add audioplayers

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const MaterialApp(home: AudioPage()));
}

class AudioPage extends StatefulWidget {
  const AudioPage({super.key});

  @override
  State<AudioPage> createState() => _AudioPageState();
}

class _AudioPageState extends State<AudioPage> {
  final player = AudioPlayer();
  bool playing = false;

  void toggleAudio() async {
    playing
        ? await player.pause()
        : await player.play(AssetSource('audio/sample.mp3'));

    setState(() => playing = !playing);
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
      child: IconButton(
        iconSize: 70,
        color: Colors.blue,
        icon: Icon(playing ? Icons.pause_circle : Icons.play_circle),
        onPressed: toggleAudio,
      ),
    ),
  );
}
/*

================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: AudioPlayer)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ IconButton

📌 AudioPlayer-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Audio File Play করা।
   - Audio Pause, Resume এবং Stop করা।
   - Audio Playback নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - AudioPlayer(): প্লেয়ার তৈরি করা।
   - play(Source): সোর্স চালু করা (AssetSource, UrlSource, DeviceFileSource, BytesSource).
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
   - Playback State

4. Child Relationship:
   - AudioPlayer কোনো Flutter Widget নয়।
   - এটি audioplayers Package-এর একটি Class।
   - UI তৈরি করতে IconButton, Slider এবং Text ব্যবহার করা হয়।

5. State Management:
   - AudioPlayer নিজে Flutter StatefulWidget নয়।
   - Audio Playback State পরিচালনার জন্য StatefulWidget ব্যবহার করা হয়েছে।
   - Playback Events Stream-এর মাধ্যমে পাওয়া যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - AudioPlayer() দিয়ে Player তৈরি হয়।
   - AssetSource() দিয়ে Local Asset Audio Load হয়।
   - UrlSource() দিয়ে Network Audio Load হয়।
   - dispose() দিয়ে Player Resource Release করতে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - AudioPlayer তৈরি করা।
   - Audio Play এবং Pause করা।
   - Audio Source ব্যবহার করা।
   - Playback State পরিচালনা করা।

================================================================================
🇧🇩 3. AUDIOPLAYER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

// AudioPlayer (from package:audioplayers)
// Note: AudioPlayer is not a widget; it is a controller class.

AudioPlayer(
  // 1. playerId
  // Type: String?
  // Default: null (auto-generated)
  playerId: null,

  // 2. source
  // Type: Source?
  // Default: null
  source: null,
);

// Properties:
player.state;             // Type: PlayerState
player.source;            // Type: Source?
player.onPlayerStateChanged; // Stream<PlayerState>
player.onPositionChanged;    // Stream<Duration>
player.onDurationChanged;    // Stream<Duration>
player.onPlayerComplete;     // Stream<void>
player.onLog;                // Stream<String>
player.onError;              // Stream<String>

// Methods:
await player.play(AssetSource('audio/sample.mp3'));
await player.play(UrlSource('https://example.com/audio.mp3'));
await player.pause();
await player.resume();
await player.stop();
await player.release();
await player.dispose();
await player.seek(const Duration(seconds: 10));
await player.setVolume(0.5);
await player.setPlaybackRate(1.5);
await player.setReleaseMode(ReleaseMode.loop);


================================================================================
🇧🇩 4. SOURCE & PLAYERSTATE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// Source (sealed class)
AssetSource('audio/sample.mp3');                  // from assets
UrlSource('https://example.com/audio.mp3');        // from network URL
DeviceFileSource('/path/to/file.mp3');             // from device file
BytesSource(Uint8List bytes);                      // from bytes in memory

// PlayerState (enum)
// Values: PlayerState.stopped, PlayerState.playing, PlayerState.paused, PlayerState.completed

// ReleaseMode (enum)
// Values: ReleaseMode.release (default after completion), ReleaseMode.loop (loop playback), ReleaseMode.stop (stop but keep resources)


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

player.onPlayerStateChanged.listen((state) {
  print(state);
});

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