import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShaderMaskPracticeApp());

class ShaderMaskPracticeApp extends StatelessWidget {
  const ShaderMaskPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ShaderMask Practice')),
        body: Center(
          child: ShaderMask(
            shaderCallback: (bounds) {
              return const LinearGradient(
                colors: [Colors.teal, Colors.teal],
              ).createShader(bounds);
            },
            blendMode: BlendMode.srcIn,
            child: const Text(
              'Shader Mask',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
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

1. ShaderMask একটি SingleChildRenderObjectWidget।
2. shaderCallback child-এর bounds গ্রহণ করে Shader তৈরি করে।
3. LinearGradient.createShader(bounds) ওই bounds-এর জন্য gradient Shader তৈরি করে।
4. blendMode: BlendMode.srcIn shader color-কে child-এর opaque pixels-এর মধ্যে দেখায়।
5. Child Text-এর original color shader-এর সঙ্গে blend হয়; gradient text effect তৈরি হয়।
6. shaderCallback bounds অনুযায়ী shader তৈরি করায় responsive size support পাওয়া যায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SHADERMASK
================================================================================

📌 ShaderMask কী?
   - Child widget-এর painted output-এর উপর Shader apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderShaderMask।

📌 Shader কী?
   - Shader হলো dart:ui-এর drawing color source।
   - LinearGradient/RadialGradient/SweepGradient থেকে createShader() দিয়ে তৈরি হয়।
   - ImageShader দিয়ে image texture shader-ও তৈরি করা যায়।

📌 Important behavior:
   1. shaderCallback required।
   2. shaderCallback child bounds-এর Rect পায়।
   3. callback একটি Shader return করে।
   4. blendMode shader ও child pixel কীভাবে combine হবে তা নির্ধারণ করে।
   5. Default blendMode হলো BlendMode.modulate।
   6. Child-এর layout size বদলায় না; শুধু paint output blend হয়।
   7. ShaderMask পুরো child subtree-তে apply হয়।

📌 Common use cases:
   - Gradient text।
   - Gradient icon।
   - Image tint/mask।
   - Animated shader effects।

📌 শেখার লক্ষ্য:
   - ShaderCallback implement করা।
   - Gradient.createShader() ব্যবহার করা।
   - BlendMode-এর effect বোঝা।
   - ShaderMask ও ColorFiltered-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHADERMASK
================================================================================

📌 Constructor:

ShaderMask({
  Key? key,
  required ShaderCallback shaderCallback,
  BlendMode blendMode = BlendMode.modulate,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. shaderCallback → ShaderCallback
   - Required।
   - Child bounds Rect গ্রহণ করে Shader return করে।

3. blendMode → BlendMode
   - Default BlendMode.modulate।
   - Shader ও child pixel কীভাবে combine হবে তা নির্ধারণ করে।

4. child → Widget?
   - Shader apply হওয়া child subtree।

================================================================================
🇧🇩 4.1 SHADERCALLBACK – TYPE
================================================================================

typedef ShaderCallback = Shader Function(Rect bounds)

1. bounds → Rect
   - Child-এর paint bounds।
   - Gradient-এর shader coordinate/size নির্ধারণে ব্যবহার হয়।

2. Return → Shader
   - LinearGradient.createShader(bounds)
   - RadialGradient.createShader(bounds)
   - SweepGradient.createShader(bounds)
   - ImageShader

================================================================================
🇧🇩 4.2 BLENDMODE – COMMON VALUES
================================================================================

1. BlendMode.srcIn
   - Shader source শুধু child destination-এর opaque area-তে visible হয়।
   - Gradient text/icon-এর common use।

2. BlendMode.srcATop
   - Destination-এর alpha বজায় রেখে source color apply করে।

3. BlendMode.modulate
   - Source ও destination color channel multiply করে।
   - ShaderMask default।

4. BlendMode.srcOver
   - Source destination-এর উপর normal alpha compositing করে।

5. BlendMode.dstIn
   - Destination source alpha দিয়ে mask হয়।

6. BlendMode.screen
   - Brightening blend effect।

📌 BlendMode-এর সম্পূর্ণ enum অনেক বড়; প্রতিটি mode-এর output বুঝতে Flutter BlendMode
   documentation ও visual experiment ব্যবহার করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Shader
   - dart:ui color source abstraction।

2. ShaderCallback
   - Bounds থেকে Shader তৈরি করার callback type।

3. LinearGradient
   - Linear shader তৈরি করে।

4. RadialGradient
   - Radial shader তৈরি করে।

5. SweepGradient
   - Sweep shader তৈরি করে।

6. ImageShader
   - Image texture shader তৈরি করে।

7. BlendMode
   - Pixel blending operation enum।

8. RenderShaderMask
   - ShaderMask-এর RenderObject implementation।

9. ColorFiltered
   - Child-এর color filter apply করে।

10. BackdropFilter
    - Child-এর পিছনের already-painted content filter করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Gradient text

ShaderMask(
  shaderCallback: (bounds) => const LinearGradient(
    colors: [Colors.teal, Colors.teal],
  ).createShader(bounds),
  blendMode: BlendMode.srcIn,
  child: const Text(
    'Gradient Text',
    style: TextStyle(fontSize: 32, color: Colors.white),
  ),
);

📌 B. Gradient icon

ShaderMask(
  shaderCallback: (bounds) => const LinearGradient(
    colors: [Colors.teal, Colors.teal],
  ).createShader(bounds),
  blendMode: BlendMode.srcIn,
  child: const Icon(Icons.favorite, size: 80, color: Colors.white),
);

📌 C. Radial shader

ShaderMask(
  shaderCallback: (bounds) => const RadialGradient(
    colors: [Colors.teal, Colors.teal],
  ).createShader(bounds),
  blendMode: BlendMode.srcIn,
  child: const Icon(Icons.star, size: 100, color: Colors.white),
);

📌 D. Image shader mask
   - Image widget-কে child হিসেবে দিয়ে shaderCallback ও BlendMode পরিবর্তন করে image tint/mask
     observe করো।

📌 E. Animate shader
   - Animation value থেকে Gradient colors/transform update করো।
   - Rebuild/repaint strategy performance অনুযায়ী বেছে নাও।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ShaderMask
- RenderShaderMask
- Shader
- ShaderCallback
- BlendMode
- LinearGradient
- RadialGradient
- SweepGradient
- ImageShader
- ColorFiltered
- BackdropFilter
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Apply a LinearGradient to Text.
2. Apply a gradient to an Icon.
3. Compare BlendMode.srcIn and modulate.
4. Try srcATop, dstIn and srcOver.
5. Use RadialGradient and SweepGradient.
6. Apply ShaderMask to an Image.
7. Change child size and inspect shaderCallback bounds.
8. Animate gradient colors.
9. Compare ShaderMask with ColorFiltered.
10. Build a gradient logo/title effect.

================================================================================
*/
