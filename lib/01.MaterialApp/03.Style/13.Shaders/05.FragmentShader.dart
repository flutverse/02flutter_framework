import 'dart:ui' show FragmentProgram, FragmentShader;

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================

Required project setup:

1. Add this shader asset to pubspec.yaml:

   flutter:
     shaders:
       - shaders/gradient.frag

2. Create shaders/gradient.frag:

   #include <flutter/runtime_effect.glsl>

   uniform vec2 uSize;
   uniform float uPhase;

   out vec4 fragColor;

   void main() {
     vec2 uv = FlutterFragCoord().xy / uSize;
     float wave = 0.5 + 0.5 * sin((uv.x + uv.y) * 10.0 + uPhase);
     vec3 startColor = vec3(0.12, 0.08, 0.48);
     vec3 endColor = vec3(0.0, 0.78, 0.62);
     vec3 color = mix(startColor, endColor, wave);
     fragColor = vec4(color, 1.0);
   }

3. Run flutter pub get after updating pubspec.yaml.
================================================================================
*/

void main() => runApp(const FragmentShaderPracticeApp());

class FragmentShaderPracticeApp extends StatelessWidget {
  const FragmentShaderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FragmentShaderPage(),
    );
  }
}

class FragmentShaderPage extends StatefulWidget {
  const FragmentShaderPage({super.key});

  @override
  State<FragmentShaderPage> createState() => _FragmentShaderPageState();
}

class _FragmentShaderPageState extends State<FragmentShaderPage> {
  late final Future<FragmentProgram> _programFuture =
      FragmentProgram.fromAsset('shaders/gradient.frag');

  FragmentShader? _shader;

  @override
  void dispose() {
    _shader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FragmentShader Practice')),
      body: Center(
        child: FutureBuilder<FragmentProgram>(
          future: _programFuture,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Text('Shader loading failed: ${snapshot.error}'),
              );
            }

            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }

            _shader ??= snapshot.data!.fragmentShader();

            return CustomPaint(
              size: const Size(300, 220),
              painter: _GradientShaderPainter(_shader!),
            );
          },
        ),
      ),
    );
  }
}

class _GradientShaderPainter extends CustomPainter {
  const _GradientShaderPainter(this.shader);

  final FragmentShader shader;

  @override
  void paint(Canvas canvas, Size size) {
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, 0.0);

    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = shader,
    );
  }

  @override
  bool shouldRepaint(covariant _GradientShaderPainter oldDelegate) {
    return oldDelegate.shader != shader;
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. FragmentProgram.fromAsset() registered .frag shader asset load করে।
2. FutureBuilder asynchronous loading state handle করে।
3. fragmentShader() loaded program থেকে FragmentShader instance তৈরি করে।
4. FragmentShader.setFloat() GLSL uniform values set করে।
5. uSize vec2-এর জন্য float index 0 ও 1 ব্যবহার হয়েছে।
6. uPhase float-এর জন্য index 2 ব্যবহার হয়েছে।
7. CustomPainter Paint.shader-এ FragmentShader assign করে।
8. Canvas.drawRect() shader-কে rectangular surface-এ render করে।
9. State.dispose() FragmentShader.dispose() call করে native resources release করে।
10. FragmentProgram reuse করা যায়; একই uniform state-এর shader instance reuse করা efficient।

================================================================================
🇧🇩 3. LEARNING TOPIC – FRAGMENTSHADER
================================================================================

📌 FragmentShader কী?
   - FragmentProgram থেকে তৈরি dart:ui Shader।
   - GPU fragment stage-এ custom pixel/color output generate করে।
   - Flutter-এর custom fragment shader GLSL source file (.frag) থেকে compile হয়।

📌 Shader workflow:
   1. GLSL .frag file লিখো।
   2. pubspec.yaml-এর flutter.shaders section-এ asset register করো।
   3. FragmentProgram.fromAsset() দিয়ে program load করো।
   4. FragmentProgram.fragmentShader() দিয়ে shader instance তৈরি করো।
   5. Uniform values ও image samplers initialize করো।
   6. Paint.shader-এ FragmentShader assign করো।
   7. Canvas দিয়ে shape paint করো।
   8. ব্যবহার শেষে FragmentShader.dispose() করো।

📌 Uniforms:
   - GLSL float, vec2, vec3, vec4 এবং supported matrix uniforms Dart থেকে set করতে হয়।
   - Float uniforms setFloat(index, value) বা named UniformFloatSlot API দিয়ে set করা যায়।
   - sampler2D uniforms setImageSampler() বা ImageSamplerSlot দিয়ে set করা হয়।
   - Float uniform index-এর মধ্যে sampler uniforms count হয় না।
   - GLSL vec2/vec3/vec4 একাধিক float slot ব্যবহার করে।

📌 Important:
   1. FragmentShader Widget নয়; এটি Shader subclass।
   2. FragmentProgram asset load asynchronous।
   3. Uninitialized float uniforms zero value পায়।
   4. Required sampler initialize না করলে result undefined হতে পারে।
   5. FragmentShader reuse করা যায়; প্রতি frame-এ নতুন instance বানিও না।
   6. Shader dispose করার পর আর ব্যবহার করা যাবে না।
   7. Shader color output 0.0–1.0 range এবং premultiplied alpha format-এ দিতে হয়।
   8. Flutter custom shaders-এ sampler2D supported; arbitrary sampler types নয়।
   9. Shader source-এ #include <flutter/runtime_effect.glsl> প্রয়োজন।
   10. FlutterFragCoord() local shader coordinate দেয়; gl_FragCoord-এর উপর নির্ভর করো না।

📌 শেখার লক্ষ্য:
   - FragmentProgram load করা।
   - FragmentShader তৈরি ও dispose করা।
   - Uniform float/vector index বুঝা।
   - Image sampler bind করা।
   - Paint.shader দিয়ে custom effect render করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FRAGMENTPROGRAM
================================================================================

📌 FragmentProgram abstract class:

1. FragmentProgram.fromAsset(String assetKey) → Future<FragmentProgram>
   - Registered compiled shader asset load করে।
   - assetKey হলো pubspec.yaml-এর flutter.shaders path।
   - Shader file অবশ্যই .frag source file হতে হবে; Flutter build tool compile করে।

2. fragmentShader() → FragmentShader
   - Program থেকে নতুন FragmentShader instance তৈরি করে।
   - একই program থেকে একাধিক independent shader instance পাওয়া যায়।

📌 FragmentProgram-এর public instance properties নেই; এটি loaded shader program represent করে।

================================================================================
🇧🇩 4.1 FRAGMENTSHADER – IMPORTANT METHODS
================================================================================

1. setFloat(int index, double value) → void
   - Float uniform-এর slot set করে।
   - vec2/vec3/vec4-এর প্রতিটি component-এর জন্য আলাদা index লাগে।
   - Sampler uniforms-এর index এই sequence-এ count হয় না।

2. setImageSampler(
     int index,
     Image image, {
       FilterQuality filterQuality = FilterQuality.none,
     }
   ) → void
   - sampler2D uniform-এ dart:ui Image bind করে।
   - Sampler index আলাদা sequence থেকে শুরু হয়।

3. getUniformFloat(String name, [int? index]) → UniformFloatSlot
   - Named float/vector component-এর slot access করে।

4. getUniformFloatArray(String name) → UniformArray<UniformFloatSlot>
   - float array uniform access করে।

5. getUniformVec2(String name) → UniformVec2Slot
   - vec2 uniform access করে।

6. getUniformVec3(String name) → UniformVec3Slot
   - vec3 uniform access করে।

7. getUniformVec4(String name) → UniformVec4Slot
   - vec4 uniform access করে।

8. getUniformMat2/Mat3/Mat4(String name)
   - Matrix uniform slot access করে।

9. getImageSampler(String name) → ImageSamplerSlot
   - Named sampler slot access করে।

10. dispose() → void
    - Native shader resources release করে।
    - Dispose-এর পরে shader method call বা Paint.shader-এ attach করা যাবে না।

================================================================================
🇧🇩 4.2 FRAGMENTSHADER – IMPORTANT PROPERTIES
================================================================================

1. debugDisposed → bool
   - Shader dispose হয়েছে কি না জানায়।

2. hashCode → int
   - Object hash code।

3. runtimeType → Type
   - Runtime type।

📌 FragmentShader নিজে uniform values-এর public property list দেয় না; slot APIs দিয়ে access করো।

================================================================================
🇧🇩 4.3 UNIFORM SLOT CLASSES
================================================================================

1. UniformFloatSlot
   - set(double value) → void
   - shaderIndex → int
   - name → String
   - index → int

2. UniformVec2Slot
   - vec2 uniform-এর x/y component set করে।

3. UniformVec3Slot
   - vec3 uniform-এর x/y/z component set করে।

4. UniformVec4Slot
   - vec4 uniform-এর চারটি component set করে।

5. UniformMat2Slot / UniformMat3Slot / UniformMat4Slot
   - Matrix uniform component set করে।

6. ImageSamplerSlot
   - set(Image image) → void
   - shaderIndex → int
   - name → String

7. UniformArray<T>
   - Uniform slot-এর indexed collection।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FragmentProgram
   - Compiled fragment shader program load ও reuse করে।

2. FragmentShader
   - Uniform values/samplers ধারণ করে এবং Paint.shader হিসেবে ব্যবহার হয়।

3. Shader
   - dart:ui shader base class।

4. CustomPainter
   - Canvas-এর উপর custom drawing করে।

5. CustomPaint
   - CustomPainter render করে।

6. Paint
   - Shader drawing configuration।

7. Canvas
   - drawRect(), drawPath() ও অন্যান্য drawing operation।

8. UniformFloatSlot
   - Named float uniform component set করে।

9. ImageSamplerSlot
   - Named image sampler set করে।

10. Image
    - sampler2D uniform-এর image source।

11. FilterQuality
    - Image sampler sampling quality।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Named uniform access

final sizeUniform = shader.getUniformVec2('uSize');
sizeUniform.x.set(300);
sizeUniform.y.set(220);

📌 B. Set a float uniform

shader.getUniformFloat('uPhase').set(1.5);

📌 C. Image sampler

shader.setImageSampler(
  0,
  image,
  filterQuality: FilterQuality.medium,
);

📌 D. Multiple shader instances
   - Same FragmentProgram থেকে fragmentShader() দুইবার call করলে independent uniforms পাওয়া যায়।
   - একই instance-এ আলাদা uniform values একসঙ্গে ধরে রাখা যায় না।

📌 E. Reuse shader
   - FragmentProgram একবার load করো।
   - FragmentShader instance reuse করো।
   - Uniform slots একবার lookup করে store করো।
   - Animation frame-এ শুধু changed uniforms update করো।

📌 F. Resource lifecycle
   - FragmentShader.dispose() ঠিক একবার call করো।
   - Dispose-এর পরে shader reuse করো না।
   - FragmentProgram load Future complete হওয়ার আগে shader তৈরি করা যাবে না।

📌 G. GLSL limitations
   - Flutter fragment shader-এ sampler2D supported।
   - UBO/SSBO ও arbitrary varying input supported নয়।
   - Float/vector uniforms ও image samplers-এর order বুঝে set করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FragmentProgram
- FragmentShader
- Shader
- UniformFloatSlot
- UniformVec2Slot
- UniformVec3Slot
- UniformVec4Slot
- UniformMat2Slot
- UniformMat3Slot
- UniformMat4Slot
- UniformArray
- ImageSamplerSlot
- CustomPainter
- CustomPaint
- Paint
- Canvas
- Image

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the registered gradient shader example.
2. Change uPhase and observe output.
3. Add a second float uniform in GLSL and set it from Dart.
4. Add a vec2 uniform and set both components.
5. Create a vec4 color uniform and use premultiplied alpha.
6. Add sampler2D and bind a dart:ui Image.
7. Compare setFloat() with getUniformFloat().set().
8. Reuse a FragmentShader across multiple paints.
9. Create two independent shader instances from one FragmentProgram.
10. Dispose the shader and explain why it cannot be used afterwards.

================================================================================
*/
