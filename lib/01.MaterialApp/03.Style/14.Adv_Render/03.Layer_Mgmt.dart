import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const LayerManagementPracticeApp());

class LayerManagementPracticeApp extends StatelessWidget {
  const LayerManagementPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LayerManagementPage(),
    );
  }
}

class LayerManagementPage extends StatefulWidget {
  const LayerManagementPage({super.key});

  @override
  State<LayerManagementPage> createState() => _LayerManagementPageState();
}

class _LayerManagementPageState extends State<LayerManagementPage> {
  final LayerLink _layerLink = LayerLink();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layer Management Practice')),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Center(
            child: CompositedTransformTarget(
              link: _layerLink,
              child: Container(
                width: 220,
                height: 64,
                alignment: Alignment.center,
                color: Colors.deepPurple,
                child: const Text(
                  'Leader / Target',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            targetAnchor: Alignment.bottomCenter,
            followerAnchor: Alignment.topCenter,
            offset: const Offset(0, 12),
            child: Container(
              width: 180,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Follower layer',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. LayerLink leader ও follower-এর মধ্যে shared link তৈরি করে।
2. CompositedTransformTarget একটি LeaderLayer তৈরি/ব্যবহার করে।
3. CompositedTransformFollower একটি FollowerLayer তৈরি/ব্যবহার করে।
4. Target ও follower একই LayerLink share করে।
5. targetAnchor ও followerAnchor দুই layer-এর alignment point match করে।
6. offset follower-এর অতিরিক্ত position নির্ধারণ করে।
7. showWhenUnlinked false হলে target link না থাকলে follower hide হয়।
8. Framework layer attach, update, detach ও resource lifecycle পরিচালনা করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – LAYER MANAGEMENT
================================================================================

📌 Layer management কী?
   - Compositing layer-এর hierarchy, parent-child relation, owner attachment ও resource lifetime
     পরিচালনা করা।
   - RenderObject painting-এর সময় layer create/reuse করতে পারে।
   - ContainerLayer child layers-এর list পরিচালনা করে।
   - LayerHandle native graphics resources যতদিন প্রয়োজন ততদিন alive রাখতে সাহায্য করে।

📌 Important concepts:
   1. Layer parent/child relationship।
   2. attach(owner) ও detach() lifecycle।
   3. ContainerLayer.append()/remove() দিয়ে child list management।
   4. markNeedsAddToScene() দিয়ে scene update প্রয়োজন জানানো।
   5. LayerHandle<T> দিয়ে layer reference/resource retention।
   6. Handle release হলে unused layer resources dispose হতে পারে।

📌 Important safety:
   - সাধারণ application widget code-এ Layer/ContainerLayer manually manage করার প্রয়োজন হয় না।
   - Custom RenderObject অতিরিক্ত layer ধরে রাখলে LayerHandle ব্যবহার করতে হয়।
   - RenderObject.layer-এর handle framework নিজে manage করে।
   - Extra layer handle RenderObject.dispose()-এ null করতে হবে।
   - Layer dispose হওয়ার পর আর ব্যবহার করা যাবে না।

📌 শেখার লক্ষ্য:
   - ContainerLayer child management বোঝা।
   - Layer attach/detach lifecycle বোঝা।
   - LayerHandle resource retention বোঝা।
   - LeaderLayer/FollowerLayer-এর high-level usage বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CONTAINERLAYER
================================================================================

ContainerLayer()

📌 ContainerLayer হলো Layer-এর subclass, যা child Layer list ধারণ করে।

1. firstChild → Layer?
   - Child list-এর প্রথম layer।

2. lastChild → Layer?
   - Child list-এর শেষ layer।

3. hasChildren → bool
   - অন্তত একটি child আছে কি না।

4. parent → ContainerLayer?
   - Parent layer।

5. attached → bool
   - Layer tree owner-এর সঙ্গে attached কি না।

6. owner → Object?
   - Attached layer tree-এর owner।

7. depth → int
   - Layer tree-তে depth।

8. engineLayer → EngineLayer?
   - Retained engine compositing layer handle।

📌 Important methods:

1. append(Layer child) → void
   - Child list-এর শেষে layer যোগ করে।
   - Child-এর parent null থাকতে হবে।

2. remove() → void
   - Layer-কে parent ContainerLayer থেকে remove করে।

3. removeAllChildren() → void
   - সব child layer remove করে।

4. attach(Object owner) → void
   - Layer ও descendants-কে owner-এর সঙ্গে attach করে।

5. detach() → void
   - Layer ও descendants detach করে।

6. addToScene(SceneBuilder builder) → void
   - Layer subtree scene builder-এ add করে।

7. markNeedsAddToScene() → void
   - Layer-এর scene representation update প্রয়োজন জানায়।

8. dispose() → void
   - Retained resources clear করে।
   - ContainerLayer children-ও remove করে।
   - সাধারণ code-এ LayerHandle lifecycle-এর বাইরে সরাসরি call করো না।

================================================================================
🇧🇩 4.1 LAYERHANDLE – RESOURCE MANAGEMENT
================================================================================

LayerHandle<T extends Layer>([T? layer])

📌 Purpose:
   - Layer-এর native graphics resources ধরে রাখে।
   - Handle null/replaced হলে আগের layer-এর reference release হয়।

1. layer → T?
   - Getter/setter।
   - Layer reference set বা null করা যায়।

📌 Important rule:
   - RenderObject.layer-এর handle framework automatically manage করে।
   - RenderObject যদি অতিরিক্ত layer store করে, নিজস্ব LayerHandle রাখতে হবে।
   - Layer আর দরকার না হলে handle.layer = null করো।
   - RenderObject.dispose()-এ সব owned handles null করতে হবে।
   - একই Layer একাধিক handle ধরে রাখতে পারে; সব handle release হওয়ার আগে resource dispose হয় না।

================================================================================
🇧🇩 4.2 LAYER – IMPORTANT LIFECYCLE METHODS
================================================================================

1. attach(Object owner) → void
   - Layer tree owner-এর সঙ্গে attach হয়।

2. detach() → void
   - Owner থেকে detach হয়।

3. addToScene(SceneBuilder builder) → void
   - Layer content scene-এ upload করে।

4. markNeedsAddToScene() → void
   - Scene update প্রয়োজন জানায়।

5. dispose() → void
   - Retained native resources release করে।
   - LayerHandle reference lifecycle manage করে; direct dispose সাধারণত application code-এর কাজ নয়।

6. addCompositionCallback(CompositionCallback callback) → VoidCallback
   - Layer composited হলে বা detach হলে callback notification দেয়।
   - Returned VoidCallback দিয়ে registration remove করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Layer
   - Compositing tree-এর base class।

2. ContainerLayer
   - Child layer hierarchy manage করে।

3. LayerHandle
   - Layer resource retention handle।

4. OffsetLayer
   - Offset-aware container layer।

5. PictureLayer
   - Recorded drawing picture ধারণ করে।

6. LeaderLayer
   - CompositedTransformTarget-এর layer implementation।

7. FollowerLayer
   - CompositedTransformFollower-এর layer implementation।

8. LayerLink
   - Leader ও follower layer connect করে।

9. CompositedTransformTarget
   - Leader layer তৈরি করে।

10. CompositedTransformFollower
    - Leader-এর সঙ্গে linked position follow করে।

11. RenderObject
    - Extra layer resource handle manage করতে পারে।

12. SceneBuilder
    - Engine scene তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. LayerHandle in a custom RenderObject

class CustomClipRenderBox extends RenderBox {
  final LayerHandle<ClipRectLayer> _clipLayer =
      LayerHandle<ClipRectLayer>();

  @override
  bool get isRepaintBoundary => true;

  @override
  void paint(PaintingContext context, Offset offset) {
    _clipLayer.layer = context.pushClipRect(
      needsCompositing,
      offset,
      Offset.zero & size,
      super.paint,
      oldLayer: _clipLayer.layer,
    );
  }

  @override
  void dispose() {
    _clipLayer.layer = null;
    super.dispose();
  }
}

📌 B. ContainerLayer child management
   - append() দিয়ে child add করো।
   - remove() দিয়ে child parent থেকে remove করো।
   - removeAllChildren() দিয়ে child list clear করো।
   - Child layer একাধিক parent-এ add করা যাবে না।

📌 C. Leader/Follower
   - একই LayerLink target/follower-এ দাও।
   - targetAnchor ও followerAnchor পরিবর্তন করে position পরীক্ষা করো।
   - Target tree থেকে remove হলে showWhenUnlinked behavior পরীক্ষা করো।

📌 D. Resource lifecycle
   - Extra layer reference LayerHandle-এ রাখো।
   - Replace/null করলে old handle release হয়।
   - dispose()-এ handle.layer = null করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Layer
- ContainerLayer
- LayerHandle
- OffsetLayer
- PictureLayer
- ClipRectLayer
- TransformLayer
- LeaderLayer
- FollowerLayer
- LayerLink
- CompositedTransformTarget
- CompositedTransformFollower
- RenderObject
- PaintingContext
- SceneBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the CompositedTransformTarget/Follower example.
2. Change targetAnchor and followerAnchor.
3. Change follower offset.
4. Set showWhenUnlinked true/false.
5. Explain the role of LayerLink.
6. Draw a diagram of ContainerLayer parent/child relationships.
7. Explain append(), remove() and removeAllChildren().
8. Explain why a custom RenderObject needs LayerHandle for extra layers.
9. Add LayerHandle cleanup to a custom RenderObject.
10. Explain why direct Layer.dispose() is not normal application-level lifecycle management.

================================================================================
*/
