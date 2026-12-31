import 'package:material_ui/material_ui.dart';
import 'package:cached_network_image/cached_network_image.dart';

// flutter pub add cached_network_image

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const CachedNetworkImgPracticeApp());
}

class CachedNetworkImgPracticeApp extends StatelessWidget {
  const CachedNetworkImgPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CachedNetworkImage Practice')),
        body: Center(
          child: CachedNetworkImage(
            imageUrl: 'https://picsum.photos/240',
            width: 240,
            height: 160,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                const SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(),
                ),
            errorWidget: (context, url, error) =>
                const Icon(Icons.broken_image),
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
3. Center CachedNetworkImage widget-টিকে page-এর কেন্দ্রে রাখছে।
4. imageUrl parameter-এ network image-এর URL দেওয়া হয়েছে।
5. width, height এবং fit image-এর display dimensions ও fitting নির্ধারণ করে।
6. placeholder callback image download চলাকালে progress indicator দেখায়।
7. errorWidget callback download বা image loading ব্যর্থ হলে fallback icon দেখায়।

📌 Dependency:
   cached_network_image package ব্যবহার করতে pubspec.yaml-এ dependency থাকতে
   হবে। প্রয়োজনে terminal-এ চালাও: flutter pub add cached_network_image

================================================================================
*/

/*

================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CachedNetworkImage)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CachedNetworkImage ]

📌 CachedNetworkImage-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Network থেকে ছবি লোড করা।
   - CachedNetworkImage package-এর মাধ্যমে downloaded image cache directory-তে রাখা।
   - Placeholder এবং error UI দেখানো।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - imageUrl: String - ছবির URL।
   - width / height: ডিসপ্লে সাইজ।
   - fit: BoxFit - ছবির ফিটিং।
   - placeholder: লোড চলাকালীন UI।
   - progressIndicatorBuilder: download progress অনুযায়ী UI।
   - errorWidget: লোড ব্যর্থ হলে fallback UI।
   - memCacheWidth / memCacheHeight: memory-তে decoded image-এর আকার নিয়ন্ত্রণ।
   - maxWidthDiskCache / maxHeightDiskCache: disk cache-এ সংরক্ষণের আগে resize করার সীমা।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Network image loading।
   - Disk cache এবং memory cache।
   - Placeholder ও error fallback UI।

4. Child Relationship:
   - CachedNetworkImage একটি Widget।
   - এর নিজস্ব child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. Widget Type and Updates:
   - CachedNetworkImage হলো StatelessWidget।
   - এটি নিজে mutable State রাখে না; image loading এবং caching-এর কাজ
     package-এর internal image stream ও cache manager infrastructure পরিচালনা করে।
   - Parent rebuild হলে নতুন configuration অনুযায়ী update হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Flutter-এর ImageCache হলো in-memory image cache; এটি নিজে persistent disk cache নয়।
   - cached_network_image package downloaded image disk cache-এ রাখতে পারে।
   - Web platform-এ package-এর caching support সীমিত; platform অনুযায়ী আচরণ আলাদা হতে পারে।
   - Image-এর cacheWidth/cacheHeight decoded image-এর pixel dimensions নিয়ন্ত্রণ করে; এগুলো disk cache size নয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - CachedNetworkImage দিয়ে network image দেখানো।
   - placeholder ও errorWidget ব্যবহার করা।
   - memory ও disk cache-এর পার্থক্য বোঝা।
   - cache dimensions কাস্টমাইজ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CACHEDNETWORKIMAGE
================================================================================

// This is a learning list of commonly used parameters, not every package parameter.

CachedNetworkImage(
  // imageUrl (required): String
  imageUrl: 'https://picsum.photos/240',

  // width / height: double?
  width: 240,
  height: 160,

  // fit: BoxFit?
  fit: BoxFit.cover,

  // placeholder: Widget Function(BuildContext, String)?
  placeholder: (context, url) => const CircularProgressIndicator(),

  // progressIndicatorBuilder: Widget Function(BuildContext, String, DownloadProgress)?
  progressIndicatorBuilder: (context, url, progress) =>
      CircularProgressIndicator(value: progress.progress),

  // errorWidget: Widget Function(BuildContext, String, Object)?
  errorWidget: (context, url, error) => const Icon(Icons.error),

  // memCacheWidth / memCacheHeight: int?
  memCacheWidth: 480,
  memCacheHeight: 320,

  // maxWidthDiskCache / maxHeightDiskCache: int?
  maxWidthDiskCache: 480,
  maxHeightDiskCache: 320,
);


================================================================================
🇧🇩 4.1 IMAGE PROVIDER – FLUTTER VS PACKAGE
================================================================================

// Flutter's NetworkImage:
const NetworkImage('https://picsum.photos/240');

// Package image provider:
CachedNetworkImageProvider('https://picsum.photos/240');

// Flutter ImageCache keeps decoded images in memory.
// cached_network_image adds disk-cache support on supported platforms.
// On web, persistent caching is not currently provided by this package.


================================================================================

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CachedNetworkImageProvider
   - Cached network image-কে ImageProvider হিসেবে সরবরাহ করে; Image widget,
     DecorationImage বা অন্য image-provider consumer-এ ব্যবহার করা যায়।

2. DownloadProgress
   - progressIndicatorBuilder callback-এ download progress information দেয়।

3. ImageCache
   - Flutter-এর in-memory decoded image cache; disk cache থেকে আলাদা।

4. BaseCacheManager / CacheManager
   - Downloaded file-এর disk caching, storage এবং cache policy পরিচালনায় ব্যবহৃত।

5. BoxFit
   - Image-এর fitting behavior নির্ধারণ করে।

6. CachedNetworkImage.evictFromCache()
   - নির্দিষ্ট URL-এর cached image memory ও disk cache থেকে evict করতে পারে।

📌 Platform note:
   cached_network_image 4.1.2-এর Web support সীমিত এবং Web-এ এই package
   persistent disk caching সরবরাহ করে না।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Network image with progress indicator

CachedNetworkImage(
  imageUrl: 'https://picsum.photos/240',
  progressIndicatorBuilder: (context, url, progress) =>
      CircularProgressIndicator(value: progress.progress),
);

📌 B. Network image with error fallback

CachedNetworkImage(
  imageUrl: 'https://invalid-url.com/image.jpg',
  errorWidget: (context, url, error) => const Icon(Icons.error),
);

📌 C. Memory cache dimensions

CachedNetworkImage(
  imageUrl: 'https://picsum.photos/800',
  memCacheWidth: 400,
  memCacheHeight: 300,
);

📌 D. Disk cache dimensions

CachedNetworkImage(
  imageUrl: 'https://picsum.photos/800',
  maxWidthDiskCache: 400,
  maxHeightDiskCache: 300,
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CachedNetworkImage
- CachedNetworkImageProvider
- DownloadProgress
- ImageProvider
- ImageCache
- BaseCacheManager
- CacheManager
- BoxFit
- Image

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display a network image with width/height/fit.
2. Add a placeholder while the image loads.
3. Add an errorWidget for an invalid URL.
4. Set memory cache dimensions.
5. Set disk cache dimensions.
6. Compare NetworkImage with CachedNetworkImageProvider.
7. Display download progress using progressIndicatorBuilder.
8. Test package behavior on Web and a native platform.

================================================================================
*/