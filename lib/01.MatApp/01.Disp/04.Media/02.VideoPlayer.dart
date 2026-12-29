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
  String? initializationError;

  @override
  void initState() {
    super.initState();

    // Initialize network video.
    controller = VideoPlayerController.networkUrl(
      Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      ),
    );

    controller.addListener(_updateUI);
    controller.initialize().then((_) {
      if (mounted) setState(() {});
    }).catchError((Object error) {
      if (mounted) {
        setState(() => initializationError = error.toString());
      }
    });
  }

  void _updateUI() {
    if (mounted) setState(() {});
  }

  Future<void> _togglePlayback() async {
    try {
      if (controller.value.isPlaying) {
        await controller.pause();
      } else {
        await controller.play();
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Video playback failed: $error')),
        );
      }
    }
  }

  @override
  void dispose() {
    controller.removeListener(_updateUI);
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VideoPlayer Practice')),
      body: Center(
        child: initializationError != null
            ? Text('Could not load video: $initializationError')
            : controller.value.isInitialized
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
                      onPressed: _togglePlayback,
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: VideoPlayer)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ AspectRatio ➔ Stack ➔ VideoPlayer

📌 VideoPlayer-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Application-এ Video প্রদর্শন ও Play করা।
   - Video Pause, Resume এবং Stop করা।
   - Video Playback Position নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - controller (required): VideoPlayerController.
   - VideoPlayerController.networkUrl(Uri): নেটওয়ার্ক ভিডিও।
   - VideoPlayerController.asset(String): অ্যাসেট ভিডিও।
   - VideoPlayerController.file(File): ফাইল ভিডিও (শুধু সমর্থিত native platform-এ; Web-এ নয়)।
   - controller.initialize(): ভিডিও প্রস্তুত করা।
   - controller.play() / pause(): প্লে/পজ।
   - controller.seekTo(Duration): পজিশন।
   - controller.setVolume(double): ভলিউম।
   - controller.setPlaybackSpeed(double): স্পিড।
   - controller.setLooping(bool): লুপিং।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Video Playback
   - Play / Pause
   - Video Seeking
   - Playback Speed
   - Volume Control
   - Video Aspect Ratio
   - Looping

4. Child Relationship:
   - VideoPlayer একটি Widget।
   - এটি VideoPlayerController গ্রহণ করে।
   - এর নিজস্ব child Property নেই।

5. State Management:
   - VideoPlayer নিজে একটি StatefulWidget।
   - VideoPlayerController হলো ValueNotifier<VideoPlayerValue>; এর পরিবর্তনে UI update করা যায়।
   - VideoPlayerController Video Playback পরিচালনা করে।
   - Controller Listener বা ValueListenableBuilder দিয়ে UI Update করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - VideoPlayerController দিয়ে Video Source নির্ধারণ করা হয়।
   - initialize() দিয়ে Video প্রস্তুত করা হয়।
   - controller.value দিয়ে Playback Information পাওয়া যায়।
   - dispose() দিয়ে Controller Resource Release করতে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - VideoPlayer ব্যবহার করা।
   - VideoPlayerController বোঝা।
   - Video Play এবং Pause করা।
   - Video Position ও Duration নিয়ন্ত্রণ করা।

================================================================================
🇧🇩 3. VIDEOPLAYER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

VideoPlayer(
  // 1. controller (Required)
  // Type: VideoPlayerController
  // Required: Yes
  // Default: No default value
  controller,

  // 2. key
  // Type: Key?
  // Default: null
  key: null,
);


================================================================================
🇧🇩 4. VIDEOPLAYERCONTROLLER – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// VideoPlayerController.networkUrl
VideoPlayerController.networkUrl(
  // 1. url (Required)
  // Type: Uri
  // Required: Yes
  Uri.parse('https://example.com/video.mp4'),

  // 2. formatHint
  // Type: VideoFormat?
  // Default: null
  formatHint: null,

  // 3. httpHeaders
  // Type: Map<String, String>
  // Default: const <String, String>{}
  httpHeaders: const <String, String>{},

  // 4. videoPlayerOptions
  // Type: VideoPlayerOptions?
  // Default: null
  videoPlayerOptions: null,

  // 5. viewType
  // Type: VideoViewType
  // Default: VideoViewType.textureView
  // Supported display mode may vary by platform.
  viewType: VideoViewType.textureView,
);

// VideoPlayerController.asset
VideoPlayerController.asset(
  // 1. assetName (Required)
  // Type: String
  // Required: Yes
  'assets/videos/sample.mp4',

  // 2. package
  // Type: String?
  // Default: null
  package: null,

  // 3. videoPlayerOptions
  // Type: VideoPlayerOptions?
  // Default: null
  videoPlayerOptions: null,

  // 4. viewType
  // Type: VideoViewType
  // Default: VideoViewType.textureView
  viewType: VideoViewType.textureView,
);

// VideoPlayerController.file (native platforms only; not supported on Web)
// import 'dart:io'; // Add this import only when using File-based playback.
// VideoPlayerController.file(File('video.mp4'));

// Methods:
await controller.initialize();
await controller.play();
await controller.pause();
await controller.seekTo(const Duration(seconds: 10));
await controller.setVolume(0.5);
await controller.setPlaybackSpeed(1.5);
await controller.setLooping(true);
await controller.dispose();

// Properties (via controller.value):
controller.value;               // VideoPlayerValue
controller.value.isInitialized; // bool
controller.value.isPlaying;     // bool
controller.value.duration;      // Duration
controller.value.position;      // Duration
controller.value.aspectRatio;   // double
controller.value.volume;        // double
controller.value.playbackSpeed; // double
controller.value.isLooping;     // bool
controller.value.isBuffering;   // bool
controller.value.hasError;      // bool
controller.value.errorDescription; // String?


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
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

📌 E. Video Seek

controller.seekTo(Duration(seconds: 10));

📌 F. Video Volume and Speed

controller.setVolume(0.5);
controller.setPlaybackSpeed(1.5);
controller.setLooping(true);

📌 G. Important Related Widgets:
   - VideoPlayer
   - VideoPlayerController
   - VideoPlayerValue
   - VideoProgressIndicator
   - AspectRatio
   - ValueListenableBuilder
   - Chewie (external package)
   - Platform support depends on video_player and its platform implementations; check the package documentation before targeting desktop platforms.

📌 H. Practice Tasks:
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