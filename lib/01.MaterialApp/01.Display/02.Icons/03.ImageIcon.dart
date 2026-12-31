import 'dart:convert';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const ImageIconPracticeApp());

class ImageIconPracticeApp extends StatelessWidget {
  const ImageIconPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // A tiny embedded PNG keeps this lesson independent of external assets.
    const pngBase64 =
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/+ZkAAAAASUVORK5CYII=';
    final imageProvider = MemoryImage(base64Decode(pngBase64));

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ImageIcon Practice')),
        body: Center(
          child: ImageIcon(
            imageProvider,
            size: 80,
            color: Colors.teal,
            semanticLabel: 'Sample image icon',
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
ImageIcon-এ MemoryImage ব্যবহার করে embedded PNG image provider দেওয়া হয়েছে।
এতে lesson চালাতে আলাদা asset file যোগ করতে হয় না। ImageIcon image-এর alpha
mask ব্যবহার করে teal tint প্রয়োগ করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MemoryImage হলো ImageProvider implementation, যা memory bytes থেকে image নেয়।
2. base64Decode encoded PNG string-কে byte data-তে রূপান্তর করে।
3. ImageIcon-এর positional image parameter-এ ImageProvider দেওয়া হয়েছে।
4. size icon-এর display size নির্ধারণ করে।
5. color image icon-এ tint প্রয়োগ করে।
6. semanticLabel screen reader-এর জন্য icon-এর অর্থ বর্ণনা করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================
ImageIcon image provider থেকে icon-like image render করে। এটি সাধারণত
monochrome বা alpha-mask icon-এর জন্য উপযোগী। ImageIcon নিজে child নেয় না।
AssetImage, NetworkImage বা MemoryImage-এর মতো ImageProvider দেওয়া যায়।
Image-এর original multi-color appearance বজায় রাখার জন্য Image widget অধিক
উপযুক্ত; ImageIcon মূলত tint করা icon display-এর জন্য।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGEICON
================================================================================
ImageIcon(
  ImageProvider<Object> image, // Required positional argument.
  Key? key,
  double? size,
  Color? color,
  String? semanticLabel,
  TextDirection? textDirection,
  bool? applyTextScaling,
  BlendMode? blendMode,
)

- image: ImageProvider<Object>; image source, required।
- size: double?; icon size; null হলে IconTheme থেকে নেয়।
- color: Color?; tint color; null হলে IconTheme color নেয়।
- semanticLabel: String?; accessibility label।
- textDirection: TextDirection?; ambient Directionality না থাকলে direction।
- applyTextScaling: bool?; text scaling অনুযায়ী icon size scale হবে কি না।
- blendMode: BlendMode?; image tint blend mode।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ImageProvider: image source abstraction।
- AssetImage: application asset থেকে image load করে।
- NetworkImage: network URL থেকে image load করে।
- FileImage: local file থেকে image load করে; dart:io প্রয়োজন।
- MemoryImage: Uint8List bytes থেকে image load করে।
- ResizeImage: image provider-এর decode size নিয়ন্ত্রণ করে।
- IconTheme: ImageIcon-এর inherited size ও color সরবরাহ করতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- MemoryImage-এর বদলে AssetImage ব্যবহার করে asset configuration শিখুন।
- NetworkImage দিয়ে remote icon পরীক্ষা করুন।
- size ও color পরিবর্তন করুন।
- blendMode পরিবর্তন করে tint behavior দেখুন।
- Multi-color artwork-এর জন্য Image widget-এর সঙ্গে তুলনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- ImageIcon
- ImageProvider
- AssetImage
- NetworkImage
- MemoryImage
- FileImage
- ResizeImage
- IconTheme

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. ImageIcon-এর size 48 করুন।
2. tint color পরিবর্তন করুন।
3. একটি AssetImage দিয়ে icon দেখান।
4. ImageIcon ও Image widget-এর পার্থক্য লিখুন।
================================================================================
*/