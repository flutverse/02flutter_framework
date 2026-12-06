import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

//flutter pub add audioplayers
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const AudioPlayerPracticeApp());
}

class AudioPlayerPracticeApp extends StatelessWidget {
  const AudioPlayerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AudioPlayerPage(),
    );
  }
}

class AudioPlayerPage extends StatefulWidget {
  const AudioPlayerPage({super.key});

  @override
  State<AudioPlayerPage> createState() => _AudioPlayerPageState();
}

class _AudioPlayerPageState extends State<AudioPlayerPage> {
  final AudioPlayer audioPlayer = AudioPlayer();

  bool isPlaying = false;

  Future<void> playAudio() async {
    await audioPlayer.play(
      AssetSource('audio/sample.mp3'),
    );

    setState(() => isPlaying = true);
  }

  Future<void> pauseAudio() async {
    await audioPlayer.pause();
    setState(() => isPlaying = false);
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AudioPlayer Practice')),
      body: Center(
        child: IconButton(
          iconSize: 70,
          color: Colors.blue,
          icon: Icon(
            isPlaying ? Icons.pause_circle : Icons.play_circle,
          ),
          onPressed: isPlaying ? pauseAudio : playAudio,
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ IconButton

📌 Purpose & Role:

1. Purpose:
   - Audio File Play করা।
   - Audio Pause, Resume এবং Stop করা।
   - Audio Playback নিয়ন্ত্রণ করা।

2. Key Features:
   - Audio Playback
   - Pause / Resume
   - Stop
   - Seek
   - Volume Control
   - Playback State

3. Child Relationship:
   - AudioPlayer কোনো Flutter Widget নয়।
   - এটি audioplayers Package-এর একটি Class।
   - UI তৈরি করতে IconButton, Slider এবং Text ব্যবহার করা হয়।

4. State Management:
   - AudioPlayer নিজে Flutter StatefulWidget নয়।
   - Audio Playback State পরিচালনার জন্য StatefulWidget ব্যবহার করা হয়েছে।
   - Playback Events Stream-এর মাধ্যমে পাওয়া যায়।

5. Important:
   - AudioPlayer() দিয়ে Player তৈরি হয়।
   - AssetSource() দিয়ে Local Asset Audio Load হয়।
   - UrlSource() দিয়ে Network Audio Load হয়।
   - dispose() দিয়ে Player Resource Release করতে হয়।

📌 Learning Objectives:
   - AudioPlayer তৈরি করা।
   - Audio Play এবং Pause করা।
   - Audio Source ব্যবহার করা।
   - Playback State পরিচালনা করা।

================================================================================
🇧🇩 3. AUDIOPLAYER – IMPORTANT METHODS
================================================================================

final player = AudioPlayer();

// 1. play()
// Plays an audio source.
await player.play(AssetSource('audio/sample.mp3'));

// 2. pause()
// Pauses playback.
await player.pause();

// 3. resume()
// Resumes playback.
await player.resume();

// 4. stop()
// Stops playback.
await player.stop();

// 5. release()
// Releases playback resources.
await player.release();

// 6. dispose()
// Disposes the player.
await player.dispose();

// 7. seek()
// Changes playback position.
await player.seek(const Duration(seconds: 10));

// 8. setVolume()
// Sets volume (0.0 to 1.0).
await player.setVolume(0.5);

// 9. setPlaybackRate()
// Changes playback speed.
await player.setPlaybackRate(1.5);

/*
================================================================================
🇧🇩 4. AUDIOPLAYER – IMPORTANT PROPERTIES & STREAMS
================================================================================
*/

// 1. state
// Type: PlayerState
// Current playback state.
player.state;

// 2. source
// Type: Source?
// Current audio source.
player.source;

// 3. onPlayerStateChanged
// Stream<PlayerState>
// Playback state changes.
player.onPlayerStateChanged;

// 4. onPositionChanged
// Stream<Duration>
// Current playback position.
player.onPositionChanged;

// 5. onDurationChanged
// Stream<Duration>
// Total audio duration.
player.onDurationChanged;

// 6. onPlayerComplete
// Stream<void>
// Fires when playback completes.
player.onPlayerComplete;

// 7. onLog
// Stream<String>
// Player log messages.
player.onLog;

// 8. onError
// Stream<String>
// Player error messages.
*/
/*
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

📌 G. Important Related Classes:
   - AudioPlayer
   - Source
   - AssetSource
   - UrlSource
   - DeviceFileSource
   - BytesSource
   - PlayerState
   - ReleaseMode

📌 H. Important Related Flutter Widgets:
   - IconButton
   - Slider
   - LinearProgressIndicator
   - StreamBuilder
   - Row
   - Column

📌 I. Practice Tasks:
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