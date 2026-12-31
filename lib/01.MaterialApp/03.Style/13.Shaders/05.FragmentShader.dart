import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FragmentShaderPracticeApp());

class FragmentShaderPracticeApp extends StatelessWidget {
  const FragmentShaderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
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
  ui.FragmentShader? _shader;
  String? _error;
  double _phase = 0.0;

  @override
  void initState() {
    super.initState();
    _loadShader();
  }

  Future<void> _loadShader() async {
    try {
      final program = await ui.FragmentProgram.fromAsset(
        'shaders/gradient.frag',
      );
      final shader = program.fragmentShader();

      if (!mounted) {
        shader.dispose();
        return;
      }

      setState(() {
        _shader = shader;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
      });
    }
  }

  @override
  void dispose() {
    _shader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shader = _shader;

    return Scaffold(
      appBar: AppBar(title: const Text('FragmentShader Practice')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _error != null
              ? Text('Shader loading failed: $_error')
              : shader == null
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomPaint(
                          size: const Size(280, 180),
                          painter: _FragmentShaderPainter(
                            shader: shader,
                            phase: _phase,
                            devicePixelRatio:
                                MediaQuery.devicePixelRatioOf(context),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text('Phase: ${_phase.toStringAsFixed(2)}'),
                        Slider(
                          value: _phase,
                          min: 0,
                          max: 6.2831853,
                          onChanged: (value) {
                            setState(() => _phase = value);
                          },
                        ),
                      ],
                    ),
        ),
      ),
    );
  }
}

class _FragmentShaderPainter extends CustomPainter {
  const _FragmentShaderPainter({
    required this.shader,
    required this.phase,
    required this.devicePixelRatio,
  });

  final ui.FragmentShader shader;
  final double phase;
  final double devicePixelRatio;

  @override
  void paint(Canvas canvas, Size size) {
    // Uniform indexes follow declaration order in shaders/gradient.frag:
    // uSize is vec2 (indexes 0 and 1), then uPhase (index 2).
    shader
      ..setFloat(0, size.width * devicePixelRatio)
      ..setFloat(1, size.height * devicePixelRatio)
      ..setFloat(2, phase);

    canvas.drawRect(
      Offset.zero & size,
      Paint()..shader = shader,
    );
  }

  @override
  bool shouldRepaint(covariant _FragmentShaderPainter oldDelegate) {
    return oldDelegate.shader != shader ||
        oldDelegate.phase != phase ||
        oldDelegate.devicePixelRatio != devicePixelRatio;
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. FragmentProgram.fromAsset() registered .frag shader asset load করে।
2. pubspec.yaml-এর flutter.shaders section-এ shaders/gradient.frag register করা আছে।
3. fragmentShader() একটি FragmentShader instance তৈরি করে।
4. FragmentShader.setFloat(index, value) shader uniform value set করে।
5. gradient.frag-এ uSize হলো vec2; তাই float indexes 0 ও 1 ব্যবহার হয়েছে।
6. uPhase হলো পরবর্তী float uniform; তাই index 2 ব্যবহার হয়েছে।
7. FlutterFragCoord() physical pixel coordinates দেয়; তাই logical Size-কে devicePixelRatio দিয়ে
   multiply করে uSize পাঠানো হয়েছে।
8. CustomPainter Canvas.drawRect() দিয়ে shader-filled rectangle আঁকে।
9. Slider phase পরিবর্তন করে; shouldRepaint() নতুন phase এলে repaint করে।
10. State.dispose() FragmentShader-এর native resources release করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FRAGMENTSHADER
================================================================================

📌 FragmentShader কী?
   - FragmentProgram থেকে তৈরি হওয়া Shader।
   - GPU fragment/pixel পর্যায়ে custom color calculation চালায়।
   - Paint.shader, ShaderMask, ImageFilter.shader-এর মতো API-তে ব্যবহার করা যায়।

📌 Shader pipeline:
   1. GLSL fragment shader source file (.frag) লিখো।
   2. pubspec.yaml-এর flutter.shaders section-এ asset register করো।
   3. FragmentProgram.fromAsset() দিয়ে program load করো।
   4. fragmentShader() দিয়ে FragmentShader তৈরি করো।
   5. setFloat()/setImageSampler() দিয়ে uniforms ও textures supply করো।
   6. Paint.shader বা অন্য shader API-তে FragmentShader ব্যবহার করো।
   7. কাজ শেষে FragmentShader.dispose() call করো।

📌 Uniforms:
   - Uniform হলো Dart side থেকে shader-এ পাঠানো input value।
   - float, vec2, vec3, vec4, mat2, mat3, mat4 এবং array uniforms support করে।
   - setFloat(index,value) float buffer-এর positional index ব্যবহার করে।
   - Uniform declaration order ও vector component count index mapping নির্ধারণ করে।

📌 Samplers:
   - sampler2D uniform-এর জন্য setImageSampler(index, image) ব্যবহার হয়।
   - ImageSampler slot API দিয়ে named sampler binding-ও পাওয়া যায়।

📌 Important:
   1. FragmentShader Widget নয়; এটি dart:ui Shader subclass।
   2. FragmentProgram হলো compiled shader program।
   3. FragmentShader instance mutable; uniform update করলে পরবর্তী draw-তে নতুন value ব্যবহার হয়।
   4. একই FragmentShader object একাধিক ভিন্ন uniform configuration-এর জন্য একসঙ্গে share করো না।
   5. আলাদা concurrent uniform state দরকার হলে আলাদা fragmentShader() instance তৈরি করো।
   6. Shader asset pubspec.yaml-এ register না করলে load হবে না।
   7. FragmentShader-এর native resources dispose করতে হয়।

📌 শেখার লক্ষ্য:
   - GLSL asset load করা।
   - FragmentProgram ও FragmentShader-এর পার্থক্য বোঝা।
   - Uniform index mapping করা।
   - FragmentShader দিয়ে custom gradient/effect আঁকা।
   - Shader resource lifecycle manage করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FRAGMENTSHADER
================================================================================

📌 FragmentShader-এর public constructor নেই।
   - FragmentProgram.fragmentShader() থেকে instance পাওয়া যায়।

📌 Important methods:

1. setFloat(int index, double value) → void
   - Uniform float buffer-এর নির্দিষ্ট index-এ value set করে।

2. setImageSampler(
     int index,
     Image image, {
       FilterQuality filterQuality = FilterQuality.none,
     }
   ) → void
   - Sampler uniform-এ Image bind করে।

3. dispose() → void
   - Native FragmentShader resources release করে।
   - Dispose-এর পর shader reuse করা যাবে না।

4. getUniformFloat(String name, [int? index]) → UniformFloatSlot
   - Named float uniform binding access করে।

5. getUniformVec2(String name) → UniformVec2Slot
   - vec2 uniform binding access করে।

6. getUniformVec3(String name) → UniformVec3Slot
   - vec3 uniform binding access করে।

7. getUniformVec4(String name) → UniformVec4Slot
   - vec4 uniform binding access করে।

8. getUniformMat2(String name) → UniformMat2Slot
   - mat2 uniform binding access করে।

9. getUniformMat3(String name) → UniformMat3Slot
   - mat3 uniform binding access করে।

10. getUniformMat4(String name) → UniformMat4Slot
    - mat4 uniform binding access করে।

11. getImageSampler(String name) → ImageSamplerSlot
    - Named image sampler binding access করে।

📌 Float array ও matrix/vector array uniforms-এর জন্য FragmentShader-এ corresponding
   getUniform...Array() methods-ও আছে।

================================================================================
🇧🇩 4.1 FRAGMENTSHADER – PROPERTIES
================================================================================

1. debugDisposed → bool
   - Debug mode-এ dispose() call হয়েছে কি না।

2. hashCode → int
   - Object hash code।

3. runtimeType → Type
   - Runtime type।

📌 Uniform values-এর জন্য সাধারণ public property getter নেই; setFloat()/typed slots ব্যবহার করো।

================================================================================
🇧🇩 4.2 FRAGMENTPROGRAM – RELATED API
================================================================================

📌 FragmentProgram:

1. FragmentProgram.fromAsset(String assetKey) → Future<FragmentProgram>
   - Registered shader asset load/compile করে program তৈরি করে।

2. fragmentShader() → FragmentShader
   - Program থেকে fresh FragmentShader instance তৈরি করে।

📌 FragmentProgram নিজে Shader নয়; fragmentShader() থেকে পাওয়া object Paint.shader-এ দিতে হয়।

================================================================================
🇧🇩 4.3 SHADER ASSET AND UNIFORM MAPPING
================================================================================

📌 pubspec.yaml:

flutter:
  shaders:
    - shaders/gradient.frag

📌 shaders/gradient.frag:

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

📌 Uniform float indexes:
   - uSize.x → 0
   - uSize.y → 1
   - uPhase → 2

📌 vec2 দুটি float index ব্যবহার করে; পরবর্তী float uniform index 2 থেকে শুরু হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FragmentProgram
   - Compiled shader program load ও FragmentShader তৈরি করে।

2. Shader
   - Paint.shader-এর base color source class।

3. FragmentShader
   - FragmentProgram থেকে তৈরি custom GPU shader।

4. Paint
   - Canvas drawing-এ shader apply করে।

5. CustomPainter
   - Canvas drawing ও uniform update পরিচালনা করে।

6. ShaderMask
   - Child output-এর উপর Shader apply করে।

7. ImageFilter.shader
   - FragmentShader দিয়ে image filter তৈরি করে; backend support প্রয়োজন।

8. Image
   - setImageSampler() texture input হিসেবে নেয়।

9. FilterQuality
   - Image sampler filtering quality।

10. UniformFloatSlot / UniformVec2Slot / ImageSamplerSlot
    - Named uniform/sampler binding API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Multiple float uniforms
   - .frag file-এ float uniforms add করো।
   - Declaration order অনুযায়ী setFloat index update করো।

📌 B. Vector uniforms
   - uniform vec2/vec3/vec4 define করো।
   - Typed uniform slot অথবা positional float indexes দিয়ে values set করো।

📌 C. Image sampler
   - GLSL-এ sampler2D uniform declare করো।
   - Dart side-এ shader.setImageSampler() দিয়ে ui.Image bind করো।

📌 D. Animation
   - AnimationController থেকে phase/time uniform update করো।
   - Repaint Listenable দিয়ে build ছাড়াই CustomPainter repaint করো।

📌 E. Resource lifecycle
   - State.dispose() এ FragmentShader.dispose() call করো।
   - একই shader disposed হওয়ার পর ব্যবহার করো না।

📌 F. Shader performance
   - Fragment shader-এ per-pixel expensive calculations কমাও।
   - Large offscreen shader effects profile করো।
   - Device/backend compatibility পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FragmentShader
- FragmentProgram
- Shader
- UniformFloatSlot
- UniformVec2Slot
- UniformVec3Slot
- UniformVec4Slot
- UniformMat2Slot
- UniformMat3Slot
- UniformMat4Slot
- ImageSamplerSlot
- Paint
- Canvas
- CustomPainter
- CustomPaint
- ShaderMask
- ImageFilter
- Image

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the FragmentShader example.
2. Change the shader's startColor and endColor.
3. Add a new float uniform and map its index.
4. Add vec2/vec3 uniforms.
5. Animate uPhase with AnimationController.
6. Add sampler2D and bind an image using setImageSampler().
7. Use named uniform slots where supported.
8. Try FragmentShader with ShaderMask.
9. Test shader on different rendering backends/devices.
10. Dispose FragmentShader correctly and explain the resource lifecycle.

================================================================================
*/
