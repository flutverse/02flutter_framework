import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PhysicalModelPracticeApp());

class PhysicalModelPracticeApp extends StatelessWidget {
  const PhysicalModelPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('PhysicalModel Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PhysicalModel(
                color: Colors.white,
                shadowColor: Colors.black54,
                elevation: 10,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(20),
                clipBehavior: Clip.antiAlias,
                child: const SizedBox(
                  width: 240,
                  height: 100,
                  child: Center(child: Text('Rounded physical surface')),
                ),
              ),
              const SizedBox(height: 32),
              const PhysicalModel(
                color: Colors.teal,
                shadowColor: Colors.black45,
                elevation: 12,
                shape: BoxShape.circle,
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  width: 120,
                  height: 120,
                  child: Center(
                    child: Icon(Icons.star, color: Colors.white, size: 48),
                  ),
                ),
              ),
            ],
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

1. PhysicalModel একটি SingleChildRenderObjectWidget।
2. color physical surface-এর fill color নির্ধারণ করে।
3. elevation surface-এর shadow depth নির্ধারণ করে।
4. shadowColor shadow-এর color নির্ধারণ করে।
5. shape rectangle অথবা circle নির্বাচন করে।
6. borderRadius rectangle shape-এর corner radius নির্ধারণ করে।
7. clipBehavior child-কে physical shape-এর মধ্যে clip করে কি না নির্ধারণ করে।
8. RenderPhysicalModel এই surface/shadow/clip painting পরিচালনা করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – PHYSICALMODEL
================================================================================

📌 PhysicalModel কী?
   - Physical surface-এর shape, elevation, shadow ও clipping তৈরি করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderPhysicalModel।

📌 Important properties:
   1. color required।
   2. shadowColor default opaque black।
   3. elevation default 0.0।
   4. shape default BoxShape.rectangle।
   5. borderRadius default null।
   6. clipBehavior default Clip.none।
   7. child optional।

📌 Shape behavior:
   - BoxShape.rectangle: rectangular surface; borderRadius apply হতে পারে।
   - BoxShape.circle: circle surface; borderRadius উপেক্ষিত হয়।
   - PhysicalModel শুধু rectangle/circle support করে; arbitrary shape-এর জন্য PhysicalShape।

📌 Important distinction:
   - PhysicalModel: BoxShape-based physical surface।
   - PhysicalShape: ShapeBorder-based physical surface।
   - Material: Material Design surface/elevation semantics সহ higher-level widget।

📌 শেখার লক্ষ্য:
   - Physical surface ও elevation বোঝা।
   - Shadow color ও elevation configure করা।
   - Shape ও clipping behavior বোঝা।
   - PhysicalModel, PhysicalShape ও Material তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PHYSICALMODEL
================================================================================

📌 Constructor:

PhysicalModel({
  Key? key,
  required Color color,
  Color shadowColor = const Color(0xFF000000),
  double elevation = 0.0,
  BoxShape shape = BoxShape.rectangle,
  BorderRadius? borderRadius,
  Clip clipBehavior = Clip.none,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. color → Color
   - Required।
   - Physical surface-এর fill color।

3. shadowColor → Color
   - Default opaque black।
   - Elevation shadow-এর color।

4. elevation → double
   - Default 0.0।
   - Surface-এর z-depth/shadow elevation।
   - Non-negative value ব্যবহার করতে হবে।

5. shape → BoxShape
   - Default BoxShape.rectangle।
   - Rectangle অথবা circle নির্বাচন করে।

6. borderRadius → BorderRadius?
   - Default null।
   - Rectangle shape-এর corner radius।
   - Circle shape-এ উপেক্ষিত হয়।

7. clipBehavior → Clip
   - Default Clip.none।
   - Child clipping behavior।

8. child → Widget?
   - Physical surface-এর child subtree।

================================================================================
🇧🇩 4.1 PHYSICALMODEL – IMPORTANT PROPERTIES
================================================================================

1. color → Color
   - Surface color।

2. shadowColor → Color
   - Shadow color।

3. elevation → double
   - Shadow depth।

4. shape → BoxShape
   - Rectangle/circle shape।

5. borderRadius → BorderRadius?
   - Rectangle corner radius।

6. clipBehavior → Clip
   - Child clipping behavior।

7. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 RELATED PHYSICALSHAPE API
================================================================================

📌 PhysicalShape:

PhysicalShape({
  Key? key,
  required CustomClipper<Path> clipper,
  required Color color,
  Color shadowColor = const Color(0xFF000000),
  double elevation = 0.0,
  Clip clipBehavior = Clip.none,
  Widget? child,
})

   - CustomClipper<Path> দিয়ে arbitrary physical shape তৈরি করে।
   - PhysicalModel-এর BoxShape rectangle/circle সীমাবদ্ধতার বাইরে ব্যবহার হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderPhysicalModel
   - PhysicalModel-এর RenderObject implementation।

2. PhysicalShape
   - Custom Path-based physical surface।

3. RenderPhysicalShape
   - PhysicalShape-এর RenderObject implementation।

4. Material
   - Material Design surface/elevation widget।

5. BoxShape
   - Rectangle/circle enum।

6. BorderRadius
   - Rounded rectangle corner geometry।

7. Clip
   - Clipping behavior enum।

8. PhysicalModelLayer
   - Physical shape/elevation-related compositing layer।

9. ShapeBorder
   - Arbitrary shape outline API।

10. CustomClipper<Path>
    - PhysicalShape-এর custom path তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Rounded rectangle

PhysicalModel(
  color: Colors.white,
  elevation: 8,
  borderRadius: BorderRadius.circular(20),
  clipBehavior: Clip.antiAlias,
  child: const SizedBox(width: 200, height: 100),
);

📌 B. Circle surface

const PhysicalModel(
  color: Colors.teal,
  elevation: 8,
  shape: BoxShape.circle,
  child: SizedBox(width: 120, height: 120),
);

📌 C. Shadow color

PhysicalModel(
  color: Colors.white,
  shadowColor: Colors.teal,
  elevation: 12,
  child: const SizedBox(width: 200, height: 100),
);

📌 D. Disable clipping
   - clipBehavior: Clip.none দিয়ে child overflow observe করো।
   - Clip.antiAlias দিয়ে shape boundary clip করো।

📌 E. Compare Material
   - Material(elevation: ...) ও PhysicalModel(elevation: ...) compare করো।
   - Material widget সাধারণ Material Design component-এর জন্য বেশি উপযুক্ত।

📌 F. Performance
   - অনেক physical shadow/layer একসঙ্গে ব্যবহার করলে raster cost বাড়তে পারে।
   - Elevation ও clipping profile করে ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PhysicalModel
- RenderPhysicalModel
- PhysicalShape
- RenderPhysicalShape
- Material
- BoxShape
- BorderRadius
- Clip
- PhysicalModelLayer
- ShapeBorder
- CustomClipper<Path>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the rectangle and circle examples.
2. Change elevation from 0 to 20.
3. Change shadowColor.
4. Change borderRadius.
5. Compare BoxShape.rectangle and circle.
6. Compare Clip.none and Clip.antiAlias.
7. Use PhysicalShape for a custom path.
8. Compare PhysicalModel with Material.
9. Profile multiple elevated surfaces.
10. Build a physical card with a custom shadow and rounded corners.

================================================================================
*/
