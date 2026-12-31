import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const VideoWrappersPracticeApp());
}

class VideoWrappersPracticeApp extends StatelessWidget {
  const VideoWrappersPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Video Wrappers Practice')),
        body: Center(
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Container(
              color: Colors.black,
              child: const Icon(Icons.play_arrow, color: Colors.white, size: 64),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget হিসেবে কাজ করছে।
2. Scaffold একটি Material page structure তৈরি করছে।
3. Center AspectRatio widget-টিকে page-এর কেন্দ্রে রাখছে।
4. aspectRatio: 16 / 9 width-to-height ratio নির্ধারণ করে।
5. AspectRatio তার parent constraints-এর মধ্যে child-এর জন্য উপযুক্ত size
   নির্ধারণের চেষ্টা করে।
6. Container black video surface-এর মতো একটি placeholder area তৈরি করে।
7. Icon শুধু visual play symbol; এই উদাহরণে কোনো video playback হচ্ছে না।

================================================================================
*//*

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ASPECTRATIO (Video Layout Wrappers)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 AspectRatio ] ➔ Container

📌 Video layout wrappers-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - video surface-কে নির্দিষ্ট aspect ratio-তে রাখা।
   - VideoPlayer-এর জন্য সঠিক আকার বজায় রাখা।
   - AspectRatio, Center, ClipRRect এবং Stack দিয়ে video surface সাজানো।
   - স্ক্রিনের সাইজ অনুযায়ী ভিডিওর প্রস্থ/উচ্চতা অনুপাত ঠিক রাখা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - aspectRatio (required - positional): width/height অনুপাত (e.g., 16/9).
   - child: ভেতরে থাকা উইজেট (সাধারণত VideoPlayer বা Container).

3. প্রধান বৈশিষ্ট্য (Key Features):
   - নির্দিষ্ট অনুপাত বজায় রাখে।
   - ভিডিও distortion রোধ করে।
   - controller.value.aspectRatio এর মান ব্যবহার করে ডাইনামিক অনুপাত দেওয়া যায়।

4. Child Relationship:
   - AspectRatio একটি single-child widget।
   - Center ও ClipRRect-ও single-child wrapper; Stack একাধিক child নিতে পারে।
   - এর child ভিডিও surface (VideoPlayer) বা অন্য উইজেট হতে পারে।

5. State Management:
   - AspectRatio একটি StatelessWidget।
   - নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - Parent rebuild হলে aspectRatio আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - controller.value.aspectRatio ব্যবহার করলে ভিডিওর অরিজিনাল অনুপাত বজায় থাকে।
   - aspectRatio অবশ্যই positive double হতে হবে।
   - AspectRatio-এর ভেতরে VideoPlayer রাখলে সঠিক সাইজে ডিসপ্লে হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - AspectRatio কনস্ট্রাক্টরের প্যারামিটার শিখা।
   - VideoPlayer-কে layout wrapper দিয়ে সাজানো।
   - VideoPlayer-এর সাথে AspectRatio ব্যবহার করা।
   - ভিডিওর সঠিক aspect ratio বজায় রাখা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ASPECTRATIO
================================================================================

AspectRatio(
  // aspectRatio (Required named parameter)
  // Type: double
  // Required: Yes
  // Default: No default value
  // Values: Any positive double (e.g., 16/9, 4/3, 1.0, controller.value.aspectRatio)
  aspectRatio: 16 / 9,

  // 2. key
  // Type: Key?
  // Default: null
  key: null,

  // 3. child (Required)
  // Type: Widget
  // Required: Yes
  // Default: No default value
  child: Container(
    color: Colors.black,
    child: const Icon(Icons.play_arrow, color: Colors.white, size: 64),
  ),
);


================================================================================
🇧🇩 4.1 RELATED API – VIDEOPLAYER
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

// VideoPlayerController (from video_player package)
// Import required: package:video_player/video_player.dart
// Current constructors:
//   VideoPlayerController.networkUrl(Uri url)
//   VideoPlayerController.asset(String assetName, {String? package})
//   VideoPlayerController.file(File file) // native platforms only; not Web
//   VideoPlayerController.contentUri(Uri uri) // platform support varies
// File-based playback requires: import 'dart:io';
//
// Methods:
//   initialize(), play(), pause(), seekTo(Duration),
//   setVolume(double), setPlaybackSpeed(double), setLooping(bool), dispose()
//
// Properties:
//   value (VideoPlayerValue), value.isInitialized, value.isPlaying,
//   value.duration, value.position, value.aspectRatio, value.volume,
//   value.playbackSpeed, value.isLooping, value.isBuffering,
//   value.hasError, value.errorDescription


================================================================================
/*
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. VideoPlayer
   - video_player package-এর controller দিয়ে video surface render করে।

2. VideoPlayerController
   - Video source initialize ও playback control করে।

3. ClipRRect
   - Child-কে rounded rectangle shape-এ clip করে; video corner round করতে কাজে লাগে।

4. Center
   - Child-কে available space-এর কেন্দ্রে রাখে।

5. Stack
   - Video-এর উপর play/pause button বা অন্য overlay বসাতে ব্যবহৃত হয়।

6. SizedBox
   - নির্দিষ্ট width ও height দিয়ে child-এর size সীমাবদ্ধ করে।

7. FittedBox
   - Child-কে available space অনুযায়ী scale ও position করে।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. AspectRatio with VideoPlayer

// Add the video_player dependency: flutter pub add video_player
// Create and initialize controller in a StatefulWidget before displaying it.

AspectRatio(
  aspectRatio: controller.value.aspectRatio,
  child: VideoPlayer(controller),
);

📌 B. AspectRatio 16:9 for YouTube-like video

AspectRatio(
  aspectRatio: 16 / 9,
  child: Container(color: Colors.black),
);

📌 C. AspectRatio 4:3, 1:1

AspectRatio(aspectRatio: 4 / 3, child: Container(color: Colors.teal.shade200));
AspectRatio(aspectRatio: 1.0, child: Container(color: Colors.teal));

📌 D. AspectRatio inside Column with width

Column(
  children: [
    AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(color: Colors.black),
    ),
    const Text('Video Title'),
  ],
);

📌 E. Clip Video with Rounded Corners

ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: AspectRatio(
    aspectRatio: controller.value.aspectRatio,
    child: VideoPlayer(controller),
  ),
);

📌 F. Center Video in Available Space

Center(
  child: AspectRatio(
    aspectRatio: 16 / 9,
    child: VideoPlayer(controller),
  ),
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AspectRatio
- VideoPlayer
- VideoPlayerController
- VideoPlayerValue
- VideoProgressIndicator
- ClipRRect
- Center
- Stack
- SizedBox
- FittedBox
- Container

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Wrap a Container with AspectRatio(16/9).
2. Use AspectRatio with controller.value.aspectRatio for a real video.
3. Create AspectRatios with 4:3, 1:1 and 3:2 ratios.
4. Place AspectRatio video inside a Column with title below.
5. Add a Play button overlay using Stack inside AspectRatio.
6. Make the video fill width but respect 16:9 height.
7. Compare AspectRatio vs SizedBox(width/height) behavior.
8. Clip a video with ClipRRect and rounded corners.
9. Observe AspectRatio behavior under tight and unbounded parent constraints.

================================================================================
*/