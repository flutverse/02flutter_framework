import 'package:material_ui/material_ui.dart';
import 'package:audioplayers/audioplayers.dart';

// Dependency: flutter pub add audioplayers
//
// Add this asset to pubspec.yaml:
// flutter:
//   assets:
//     - assets/audio/sample.mp3
//
// AudioCache applies the default "assets/" prefix.
// Therefore use AssetSource('audio/sample.mp3') below.

void main() {
  runApp(
    MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const AudioPage(),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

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
      switch (player.state) {
        case PlayerState.playing:
          await player.pause();
          break;
        case PlayerState.paused:
          await player.resume();
          break;
        case PlayerState.stopped:
        case PlayerState.completed:
          await player.play(AssetSource('audio/sample.mp3'));
          break;
        case PlayerState.disposed:
          return;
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
  Widget build(BuildContext context) {
    return Scaffold(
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
                  color: Colors.teal,
                  icon: Icon(
                    isPlaying ? Icons.pause_circle : Icons.play_circle,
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
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. AudioPage হলো StatefulWidget; এটি playback UI এবং local state পরিচালনা করে।
2. AudioPlayer একটি package controller; এটি Flutter Widget নয়।
3. player field-এ একটি AudioPlayer instance রাখা হয়েছে।
4. toggleAudio() current PlayerState অনুযায়ী pause, resume অথবা নতুন করে play করে।
5. _isBusy একই সময়ে একাধিক playback command পাঠানো আটকায়।
6. onPlayerStateChanged একটি Stream<PlayerState>; StreamBuilder এটি listen করে।
7. try/catch playback command-এর asynchronous error ধরে।
8. dispose() page সরানোর সময় AudioPlayer-এর resource release করে।

📌 Asset setup:
   - assets/audio/sample.mp3 ফাইলটি project-এ থাকতে হবে।
   - pubspec.yaml-এ assets/audio/sample.mp3 declare করতে হবে।
   - AssetSource('audio/sample.mp3')-এ assets/ prefix পুনরায় দিতে হয় না।

================================================================================
🇧🇩 3. LEARNING TOPIC / PACKAGE FOCUSED EXPLANATION
================================================================================

📌 AudioPlayer-এর কাজ:
   - একটি audio source play, pause, resume এবং stop করা।
   - playback position, duration, volume এবং playback rate নিয়ন্ত্রণ করা।
   - playback state ও progress stream-এর মাধ্যমে UI-তে পাঠানো।

📌 AudioPlayer Widget নয়:
   - audioplayers package-এর AudioPlayer একটি controller class।
   - UI তৈরিতে IconButton, Slider, Text এবং StreamBuilder-এর মতো Widget লাগে।
   - একই AudioPlayer instance এক সময়ে একটি audio source চালায়।
   - একাধিক audio একসঙ্গে চালাতে একাধিক AudioPlayer instance তৈরি করা যায়।

📌 Source-এর ধরন:
   - AssetSource: application asset থেকে audio।
   - UrlSource: network URL থেকে audio।
   - DeviceFileSource: device file path থেকে audio।
   - BytesSource: memory-তে থাকা audio bytes থেকে audio।

📌 Playback state:
   - stopped: player বন্ধ।
   - playing: audio চলছে।
   - paused: audio pause করা হয়েছে।
   - completed: audio playback শেষ।
   - disposed: player resource dispose করা হয়েছে।

📌 গুরুত্বপূর্ণ পার্থক্য:
   - pause() বর্তমান playback position রেখে থামায়।
   - resume() paused বা stopped অবস্থান থেকে চালু করে।
   - stop() playback থামিয়ে position reset করতে পারে।
   - release() platform resource ছেড়ে দেয়; player-কে আবার ব্যবহার করতে হলে
     নতুন source বা playback setup প্রয়োজন হতে পারে।
   - dispose() player ও তার stream controllers বন্ধ করে; এরপর player ব্যবহার করা যাবে না।

📌 শেখার লক্ষ্য:
   - AudioPlayer তৈরি ও dispose করা।
   - Source অনুযায়ী audio play করা।
   - pause, resume, stop এবং seek-এর পার্থক্য বোঝা।
   - StreamBuilder দিয়ে playback state দেখানো।
   - asynchronous error handle করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – AUDIOPLAYER
================================================================================

AudioPlayer({String? playerId})

📌 Constructor:
   - playerId: String?; Default: null।
   - null হলে package স্বয়ংক্রিয়ভাবে unique player ID তৈরি করে।

📌 Common Properties:

1. playerId
   - Type: String
   - Player-এর unique identifier।

2. state
   - Type: PlayerState
   - বর্তমান playback state।

3. source
   - Type: Source?
   - বর্তমানে নির্ধারিত audio source।

4. volume
   - Type: double
   - বর্তমান volume value।

5. playbackRate
   - Type: double
   - বর্তমান playback speed।

6. releaseMode
   - Type: ReleaseMode
   - Playback শেষে player-এর release behavior।

7. onPlayerStateChanged
   - Type: Stream<PlayerState>
   - Playback state পরিবর্তনের stream।

8. onPositionChanged
   - Type: Stream<Duration>
   - Playback position পরিবর্তনের stream।

9. onDurationChanged
   - Type: Stream<Duration>
   - Audio duration পাওয়ার বা পরিবর্তনের stream।

10. onPlayerComplete
    - Type: Stream<void>
    - Playback সম্পূর্ণ হলে event দেয়।

11. onSeekComplete
    - Type: Stream<void>
    - Seek operation সম্পূর্ণ হলে event দেয়।

12. onLog
    - Type: Stream<String>
    - Player log event দেয়।

📌 Common Methods:

1. play(Source source, {...})
   - নির্দিষ্ট source play করে।

2. pause()
   - চলমান audio pause করে।

3. resume()
   - paused বা stopped audio resume করে।

4. stop()
   - Playback বন্ধ করে।

5. seek(Duration position)
   - নির্দিষ্ট position-এ যায়।

6. getCurrentPosition()
   - Current playback position ফেরত দেয়।

7. getDuration()
   - Audio duration ফেরত দেয়।

8. setVolume(double volume)
   - Volume নির্ধারণ করে; সাধারণ range 0.0 থেকে 1.0।

9. setPlaybackRate(double playbackRate)
   - Playback speed নির্ধারণ করে।

10. setReleaseMode(ReleaseMode releaseMode)
    - Playback শেষে release behavior নির্ধারণ করে।

11. release()
    - Player-এর platform resource release করে।

12. dispose()
    - Player ও stream controllers বন্ধ করে।

📌 Error handling:
   - AudioPlayer-এর onError নামে property নেই।
   - Async method-এর error try/catch দিয়ে handle করো।
   - নিজে stream.listen() করলে প্রয়োজন অনুযায়ী onError callback দাও।

================================================================================
🇧🇩 4.1 SOURCE, PLAYERSTATE AND RELEASEMODE
================================================================================

// Source examples
AssetSource('audio/sample.mp3');
UrlSource('https://example.com/audio.mp3');
DeviceFileSource('/path/to/audio.mp3');
BytesSource(audioBytes); // audioBytes হলো Uint8List

// PlayerState enum
PlayerState.stopped
PlayerState.playing
PlayerState.paused
PlayerState.completed
PlayerState.disposed

// ReleaseMode enum
ReleaseMode.release
ReleaseMode.loop
ReleaseMode.stop

// PlayerMode enum (deprecated in current audioplayers releases)
// PlayerMode.mediaPlayer
// PlayerMode.lowLatency

📌 BytesSource ব্যবহার করলে dart:typed_data থেকে Uint8List import করতে হবে।
📌 PlayerMode deprecated: lowLatency mode কেবল deprecated
   audioplayers_android implementation-এ সমর্থিত এবং ভবিষ্যৎ release-এ
   সরিয়ে ফেলা হতে পারে। নতুন project-এ PlayerMode ব্যবহার না করাই উচিত।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Source
   - AudioPlayer.play() যে audio source গ্রহণ করে তার base type।

2. AssetSource / UrlSource / DeviceFileSource / BytesSource
   - আলাদা location বা format থেকে audio source তৈরি করে।

3. AudioCache
   - Application asset audio temporary location-এ cache করে play করতে সাহায্য করে।

4. StreamBuilder
   - AudioPlayer-এর stream subscribe করে UI rebuild করে।

5. StreamSubscription
   - listen() দিয়ে stream subscribe করলে subscription cancel করতে হয়।

6. Duration
   - Playback position, duration এবং seek-এর সময় নির্ধারণ করে।

7. Slider
   - Volume বা playback position control করার UI দিতে পারে।

8. PlayerState / ReleaseMode / PlayerMode
   - Playback state ও player behavior নির্ধারণের enum।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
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

📌 F. Playback State Stream

player.onPlayerStateChanged.listen(
  (state) {
    debugPrint('Player state: ${state.name}');
  },
  onError: (Object error, StackTrace stackTrace) {
    debugPrint('Playback stream error: $error');
  },
);

// Keep and cancel the StreamSubscription when its listener is no longer needed.

📌 G. Playback Completion

player.onPlayerComplete.listen((_) {
  debugPrint('Audio completed');
});

📌 H. Loop Audio

await player.setReleaseMode(ReleaseMode.loop);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AudioPlayer
- AudioCache
- Source
- AssetSource
- UrlSource
- DeviceFileSource
- BytesSource
- PlayerState
- ReleaseMode
- PlayerMode
- StreamBuilder
- StreamSubscription
- IconButton
- Slider
- Duration

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Play an audio file from application assets.
2. Play an audio file from a network URL.
3. Implement Play, Pause and Resume separately.
4. Implement Stop and replay from the beginning.
5. Create a volume Slider.
6. Display current playback position and total duration.
7. Create a seekable audio progress Slider.
8. Detect audio completion using onPlayerComplete.
9. Enable looping with ReleaseMode.loop.
10. Dispose the player and verify that it is not used afterwards.

================================================================================
*/
