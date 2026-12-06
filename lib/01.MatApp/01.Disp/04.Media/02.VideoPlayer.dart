import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const VideoPlayerPracticeApp());
}

class VideoPlayerPracticeApp extends StatelessWidget {
  const VideoPlayerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: VideoPlayerPage(),
    );
  }
}

class VideoPlayerPage extends StatefulWidget {
  const VideoPlayerPage({super.key});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late final VideoPlayerController controller;

  @override
  void initState() {
    super.initState();

    // Initialize network video.
    controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );

    controller.initialize().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VideoPlayer Practice')),
      body: Center(
        child: controller.value.isInitialized
            ? AspectRatio(
                aspectRatio: controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    VideoPlayer(controller),

                    // Play / Pause Button
                    IconButton(
                      iconSize: 65,
                      color: Colors.white,
                      icon: Icon(
                        controller.value.isPlaying
                            ? Icons.pause_circle
                            : Icons.play_circle,
                      ),
                      onPressed: () {
                        setState(() {
                          controller.value.isPlaying
                              ? controller.pause()
                              : controller.play();
                        });
                      },
                    ),
                  ],
                ),
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ AspectRatio ➔ Stack ➔ VideoPlayer

📌 Purpose & Role:

1. Purpose:
   - Application-এ Video প্রদর্শন ও Play করা।
   - Video Pause, Resume এবং Stop করা।
   - Video Playback Position নিয়ন্ত্রণ করা।

2. Key Features:
   - Video Playback
   - Play / Pause
   - Video Seeking
   - Playback Speed
   - Volume Control
   - Video Aspect Ratio
   - Looping

3. Child Relationship:
   - VideoPlayer একটি Widget।
   - এটি VideoPlayerController গ্রহণ করে।
   - এর নিজস্ব child Property নেই।

4. State Management:
   - VideoPlayer একটি StatelessWidget।
   - VideoPlayerController Video Playback পরিচালনা করে।
   - Controller Listener বা ValueListenableBuilder দিয়ে UI Update করা যায়।

5. Important:
   - VideoPlayerController দিয়ে Video Source নির্ধারণ করা হয়।
   - initialize() দিয়ে Video প্রস্তুত করা হয়।
   - controller.value দিয়ে Playback Information পাওয়া যায়।
   - dispose() দিয়ে Controller Resource Release করতে হয়।

📌 Learning Objectives:
   - VideoPlayer ব্যবহার করা।
   - VideoPlayerController বোঝা।
   - Video Play এবং Pause করা।
   - Video Position ও Duration নিয়ন্ত্রণ করা।

================================================================================
🇧🇩 3. VIDEOPLAYER – CONSTRUCTOR
================================================================================

VideoPlayer(
  // 1. controller
  // Type: VideoPlayerController
  // Required: Yes
  controller: controller,

  // 2. key
  // Type: Key?
  // Default: null
  key: null,
);

/*
================================================================================
🇧🇩 4. VIDEOPLAYERCONTROLLER – IMPORTANT METHODS
================================================================================
*/

// 1. initialize()
// Initializes the video.
await controller.initialize();

// 2. play()
// Plays the video.
await controller.play();

// 3. pause()
// Pauses the video.
await controller.pause();

// 4. seekTo()
// Changes video position.
await controller.seekTo(
  const Duration(seconds: 10),
);

// 5. setVolume()
// Sets volume (0.0 to 1.0).
await controller.setVolume(0.5);

// 6. setPlaybackSpeed()
// Changes playback speed.
await controller.setPlaybackSpeed(1.5);

// 7. setLooping()
// Enables or disables looping.
await controller.setLooping(true);

// 8. dispose()
// Releases controller resources.
await controller.dispose();
*/
/*
================================================================================
🇧🇩 5. VIDEOPLAYERCONTROLLER – IMPORTANT PROPERTIES
================================================================================
*/
/*
// 1. value
// Type: VideoPlayerValue
// Contains current video information.
controller.value;

// 2. isInitialized
controller.value.isInitialized;

// 3. isPlaying
controller.value.isPlaying;

// 4. duration
controller.value.duration;

// 5. position
controller.value.position;

// 6. aspectRatio
controller.value.aspectRatio;

// 7. volume
controller.value.volume;

// 8. playbackSpeed
controller.value.playbackSpeed;

// 9. isLooping
controller.value.isLooping;

// 10. isBuffering
controller.value.isBuffering;

// 11. hasError
controller.value.hasError;

// 12. errorDescription
controller.value.errorDescription;

/*
================================================================================
🇧🇩 6. VIDEO SOURCE TYPES
================================================================================
*/

// A. Network Video
VideoPlayerController.networkUrl(
  Uri.parse('https://example.com/video.mp4'),
);

// B. Asset Video
VideoPlayerController.asset('assets/videos/sample.mp4');

// C. File Video
VideoPlayerController.file(File('video.mp4'));

// D. Content URI (where supported)
VideoPlayerController.contentUri(
  Uri.parse('content://example/video'),
);
*/
/*
================================================================================
🇧🇩 7. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Display Video

VideoPlayer(controller);

📌 B. Maintain Video Aspect Ratio

AspectRatio(
  aspectRatio: controller.value.aspectRatio,
  child: VideoPlayer(controller),
);

📌 C. Video Progress Indicator

VideoProgressIndicator(
  controller,
  allowScrubbing: true,
);

📌 D. Listen to Video Changes

ValueListenableBuilder(
  valueListenable: controller,
  builder: (context, value, child) {
    return Text(
      value.isPlaying ? 'Playing' : 'Paused',
    );
  },
);

📌 E. Important Related Classes & Widgets:
   - VideoPlayer
   - VideoPlayerController
   - VideoPlayerValue
   - VideoProgressIndicator
   - AspectRatio
   - ValueListenableBuilder
   - Chewie (external package)

📌 F. Practice Tasks:
   1. Play a Network Video.
   2. Play an Asset Video.
   3. Implement Play and Pause.
   4. Implement Video Seeking.
   5. Create a Volume Slider.
   6. Display Video Duration.
   7. Create a Video Progress Bar.
   8. Enable Video Looping.
   9. Change Playback Speed.

================================================================================
*/
