import 'dart:typed_data';

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const VerticesPracticeApp());

class VerticesPracticeApp extends StatelessWidget {
  const VerticesPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Vertices Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 220),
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
    final vertices = Vertices(
      VertexMode.triangles,
      [
        Offset(size.width * 0.5, 10),
        Offset(10, size.height - 10),
        Offset(size.width - 10, size.height - 10),
      ],
      colors: [
        Colors.teal.shade200,
        Colors.teal,
        Colors.teal.shade900,
      ],
    );

    try {
      canvas.drawVertices(
        vertices,
        BlendMode.srcOver,
        Paint(),
      );
    } finally {
      vertices.dispose();
    }
  }

  @override
  bool shouldRepaint(covariant _VerticesPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Vertices object triangle-এর vertex data ধারণ করে।
2. VertexMode.triangles positions-কে independent triangle groups হিসেবে interpret করে।
3. positions list-এ তিনটি Offset দেওয়া হয়েছে।
4. colors list প্রতিটি vertex-এর color নির্ধারণ করে।
5. Canvas.drawVertices() triangle rasterize করে।
6. BlendMode.srcOver vertex colors-কে destination canvas-এর উপর paint করে।
7. vertices.dispose() native vertex resources release করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – VERTICES
================================================================================

📌 Vertices কী?
   - dart:ui class, যা Canvas.drawVertices()-এর জন্য vertex geometry data ধারণ করে।
   - প্রতিটি vertex-এর position, optional color ও optional texture coordinate থাকতে পারে।
   - Triangles, triangle strips ও triangle fans তৈরি করতে ব্যবহৃত হয়।

📌 Vertex components:
   1. positions: Canvas coordinate space-এ vertex points।
   2. colors: প্রতিটি vertex-এর optional color।
   3. textureCoordinates: প্রতিটি vertex-এর optional texture position।
   4. indices: কোন vertex কোন triangle-এ ব্যবহৃত হবে তার index list।

📌 VertexMode:
   - triangles: প্রতি তিনটি vertex একটি independent triangle।
   - triangleStrip: পরপর triangle-গুলো পাশের একটি edge share করে।
   - triangleFan: সব triangle একটি common center vertex share করে।

📌 Important:
   1. positions list empty হতে পারে না।
   2. colors ও textureCoordinates দিলে positions-এর length-এর সঙ্গে match করতে হবে।
   3. indices দিলে সেগুলো valid vertex index হতে হবে।
   4. Vertex colors Paint color/shader-এর সঙ্গে BlendMode অনুযায়ী combine হয়।
   5. Vertices একটি native resource handle; ব্যবহার শেষে dispose() করো।

📌 শেখার লক্ষ্য:
   - Triangle mesh তৈরি করা।
   - VertexMode-এর পার্থক্য বোঝা।
   - Vertex colors ও texture coordinates ব্যবহার করা।
   - Raw typed data দিয়ে vertex geometry তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – VERTICES
================================================================================

📌 A. Vertices constructor

Vertices(
  VertexMode mode,
  List<Offset> positions, {
  List<Color>? colors,
  List<Offset>? textureCoordinates,
  List<int>? indices,
})

1. mode → VertexMode
   - Required।
   - Vertex points কীভাবে triangle-এ combine হবে।

2. positions → List<Offset>
   - Required।
   - Canvas coordinate space-এ vertex positions।

3. colors → List<Color>?
   - Optional।
   - প্রতিটি vertex-এর color।
   - দিলে positions-এর length-এর সঙ্গে match করতে হবে।

4. textureCoordinates → List<Offset>?
   - Optional।
   - প্রতিটি vertex-এর texture coordinate।
   - দিলে positions-এর length-এর সঙ্গে match করতে হবে।

5. indices → List<int>?
   - Optional।
   - Vertex index sequence; নির্দিষ্ট triangle order তৈরি করে।

📌 B. Vertices.raw constructor

Vertices.raw(
  VertexMode mode,
  Float32List positions, {
  Int32List? colors,
  Float32List? textureCoordinates,
  Uint16List? indices,
})

   - Engine-compatible typed data format ব্যবহার করে।
   - External binary/source data থেকে vertex data parse করলে conversion overhead কমাতে পারে।

================================================================================
🇧🇩 4.1 VERTICES – PROPERTIES AND LIFECYCLE
================================================================================

1. debugDisposed → bool
   - Debug mode-এ এই Vertices handle dispose হয়েছে কি না।

2. dispose() → void
   - Underlying vertex data resource-এর এই handle release করে।
   - Dispose-এর পর object আর ব্যবহার করা যাবে না।

3. hashCode → int
   - Object hash code।

4. runtimeType → Type
   - Runtime class type।

📌 Vertices-এর positions/colors list read করার public getter নেই; constructor data internally
   encode করে রাখে।

================================================================================
🇧🇩 4.2 VERTEXMODE – ENUM VALUES
================================================================================

1. VertexMode.triangles
   - প্রতি তিনটি vertex একটি independent triangle।
   - Vertex count 3-এর multiple হওয়া উচিত, যদি indices না থাকে।

2. VertexMode.triangleStrip
   - Sliding sequence of triangles; adjacent triangles একটি edge share করে।

3. VertexMode.triangleFan
   - প্রথম vertex common center; পরবর্তী pairs triangles তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Canvas.drawVertices()
   - Vertices data Canvas-এ আঁকে।

2. VertexMode
   - Vertex geometry-এর triangle assembly mode।

3. Offset
   - Vertex position/coordinate।

4. Color
   - Vertex color data।

5. BlendMode
   - Paint color/shader ও vertex colors কীভাবে combine হবে তা নির্ধারণ করে।

6. Paint
   - Vertex drawing-এর color/shader configuration।

7. ImageShader
   - Vertex texture mapping-এর জন্য image shader।

8. LinearGradient
   - Vertex paint-এর shader হিসেবে ব্যবহার করা যায়।

9. Float32List
   - Raw position/texture coordinate data।

10. Uint16List
    - Raw vertex indices।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Triangle

final vertices = Vertices(
  VertexMode.triangles,
  const [
    Offset(100, 10),
    Offset(10, 100),
    Offset(190, 100),
  ],
);

📌 B. Vertex colors

final vertices = Vertices(
  VertexMode.triangles,
  const [
    Offset(100, 10),
    Offset(10, 100),
    Offset(190, 100),
  ],
  colors: const [
    Colors.teal,
    Colors.teal,
    Colors.teal,
  ],
);

📌 C. Triangle strip
   - চারটি vertex দিয়ে two connected triangles তৈরি করো।
   - Vertex order বদলে triangle orientation observe করো।

📌 D. Triangle fan
   - একটি center vertex এবং চারপাশের points দিয়ে fan তৈরি করো।
   - Circle-like polygon approximation তৈরি করো।

📌 E. Texture coordinates
   - positions-এর সমান সংখ্যক textureCoordinates দাও।
   - Paint.shader-এ ImageShader দিয়ে texture mapping পরীক্ষা করো।

📌 F. Raw vertices
   - Float32List positions ও Uint16List indices তৈরি করো।
   - Vertices.raw() ব্যবহার করে equivalent geometry তৈরি করো।

📌 G. Resource lifecycle
   - try/finally দিয়ে vertices.dispose() ensure করো।
   - Dispose-এর পর একই Vertices object reuse করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Vertices
- VertexMode
- Canvas
- Paint
- BlendMode
- Offset
- Color
- Shader
- ImageShader
- LinearGradient
- Float32List
- Int32List
- Uint16List
- CustomPainter
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Draw a triangle using VertexMode.triangles.
2. Add three different vertex colors.
3. Create two connected triangles using triangleStrip.
4. Create a triangle fan.
5. Use indices to control triangle order.
6. Add textureCoordinates.
7. Apply an ImageShader to the vertices.
8. Compare BlendMode.dst and BlendMode.src.
9. Create equivalent data using Vertices.raw().
10. Dispose Vertices correctly after drawing.

================================================================================
*/
