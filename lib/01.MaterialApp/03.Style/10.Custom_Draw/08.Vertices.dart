// File: 08.Vertices.dart
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const VerticesPracticeApp());
}

class VerticesPracticeApp extends StatelessWidget {
  const VerticesPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Vertices Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CustomPaint(
            size: const Size(240, 160),
            painter: _VerticesPainter(),
          ),
        ),
      ),
    );
  }
}

class _VerticesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final positions = <Offset>[
      Offset(0, 0),
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ];
    final colors = <Color>[
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.yellow,
    ];
    final vertices = ui.Vertices(
      ui.VertexMode.triangleStrip,
      positions,
      colors: colors,
    );
    final paint = Paint()..style = PaintingStyle.fill;
    canvas.drawVertices(vertices, BlendMode.srcOver, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Vertices)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CustomPaint ]

📌 Vertices-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - dart:ui Vertices ব্যবহার করে Canvas-এ vertex-based triangle mesh আঁকা।
   - drawVertices() দিয়ে textured/colorful mesh রেন্ডার করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - mode: VertexMode - কিভাবে vertex গুলো triangle হিসেবে গঠিত হবে।
   - positions: List<Offset> - vertex অবস্থান।
   - textureCoordinates: List<Offset>? - texture coordinate।
   - colors: List<Color>? - vertex color।
   - indices: Uint16List? - index buffer।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Triangle mesh rendering
   - Vertex coloring
   - Texture mapping
   - BlendMode support

4. Child Relationship:
   - CustomPaint-এর painter হিসেবে ব্যবহৃত।

5. State Management:
   - CustomPainter; shouldRepaint দিয়ে repaint নিয়ন্ত্রণ।

6. গুরুত্বপূর্ণ বিষয়:
   - Vertices dart:ui class, Widget নয়।
   - Canvas.drawVertices() দিয়ে আঁকা হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - VertexMode বোঝা।
   - positions/colors/indices ব্যবহার করা।
   - drawVertices দিয়ে mesh আঁকা।

================================================================================
🇧🇩 3. VERTICES – ALL CONSTRUCTOR PARAMETERS
================================================================================

ui.Vertices(
  // 1. mode (required)
  // Type: ui.VertexMode
  // Values: triangles, triangleStrip, triangleFan
  ui.VertexMode.triangleStrip,

  // 2. positions (required)
  // Type: List<Offset>
  positions,

  // 3. textureCoordinates
  // Type: List<Offset>?
  // Default: null
  textureCoordinates: null,

  // 4. colors
  // Type: List<Color>?
  // Default: null
  colors: colors,

  // 5. indices
  // Type: Uint16List?
  // Default: null
  indices: null,
);

================================================================================
🇧🇩 4. PAINT – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Paint(
  // 1. color
  // Type: Color
  // Default: Color(0xFF000000)
  color: Colors.black,

  // 2. style
  // Type: PaintingStyle
  // Default: PaintingStyle.fill
  // Values: fill, stroke
  style: PaintingStyle.fill,

  // 3. strokeWidth
  // Type: double
  // Default: 0.0
  strokeWidth: 0.0,

  // 4. strokeCap
  // Type: StrokeCap
  // Default: StrokeCap.butt
  strokeCap: StrokeCap.butt,

  // 5. strokeJoin
  // Type: StrokeJoin
  // Default: StrokeJoin.miter
  strokeJoin: StrokeJoin.miter,

  // 6. blendMode
  // Type: BlendMode
  // Default: BlendMode.srcOver
  blendMode: BlendMode.srcOver,
);

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Triangle Strip Mesh
canvas.drawVertices(vertices, BlendMode.srcOver, paint);

📌 B. With Indices
ui.Vertices(ui.VertexMode.triangles, positions, indices: indices);

📌 C. Textured Vertices
ui.Vertices(ui.VertexMode.triangles, positions, textureCoordinates: texCoords);

📌 D. Important Related:
   - Vertices
   - VertexMode
   - Canvas.drawVertices
   - Paint
   - BlendMode

📌 E. Practice Tasks:
   1. Draw a colored triangle mesh.
   2. Use triangleStrip mode.
   3. Add vertex colors.
   4. Apply texture coordinates.
   5. Use indices for shared vertices.

================================================================================
*/
