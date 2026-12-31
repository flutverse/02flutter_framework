import 'dart:ui' show DisplayFeatureType;

import 'package:material_ui/material_ui.dart';
void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: FoldableDualScreenPage(),
    );
  }
}

class FoldableDualScreenPage extends StatelessWidget {
  const FoldableDualScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foldable Dual Screen'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final displayFeatures = MediaQuery.displayFeaturesOf(context);

          final separatingFeatures = displayFeatures.where((feature) {
            return (feature.type == DisplayFeatureType.hinge ||
                    feature.type == DisplayFeatureType.fold) &&
                (feature.bounds.width > 0 || feature.bounds.height > 0);
            }).toList();

          final separatingFeature = separatingFeatures.isNotEmpty
              ? separatingFeatures.first
              : null;

          if (separatingFeature != null) {
            return _buildDualScreenLayout(separatingFeature.bounds);
          }

          if (constraints.maxWidth >= 900) {
            return _buildWideLayout();
          }

          return _buildSingleScreenLayout();
        },
      ),
    );
  }

  Widget _buildDualScreenLayout(Rect featureBounds) {
    // A tall, narrow hinge separates left and right panes.
    final bool isVerticalHinge = featureBounds.height > featureBounds.width;

    if (isVerticalHinge) {
      return Row(
        children: [
          Expanded(
            child: _buildPanel(
              title: 'Primary Panel',
              description: 'Main content area',
              color: Colors.teal.shade100,
            ),
          ),
          SizedBox(width: featureBounds.width),
          Expanded(
            child: _buildPanel(
              title: 'Secondary Panel',
              description: 'Additional content area',
              color: Colors.teal.shade200,
            ),
          ),
        ],
      );
    }

    // A wide, short fold separates top and bottom panes.
    return Column(
      children: [
        Expanded(
          child: _buildPanel(
            title: 'Primary Panel',
            description: 'Main content area',
            color: Colors.teal.shade100,
          ),
        ),
        SizedBox(height: featureBounds.height),
        Expanded(
          child: _buildPanel(
            title: 'Secondary Panel',
            description: 'Additional content area',
            color: Colors.teal.shade200,
          ),
        ),
      ],
    );
  }

  Widget _buildWideLayout() {
    return Row(
      children: [
        Expanded(
          child: _buildPanel(
            title: 'Primary Panel',
            description: 'Main content area',
            color: Colors.teal.shade100,
          ),
        ),
        Expanded(
          child: _buildPanel(
            title: 'Secondary Panel',
            description: 'Additional content area',
            color: Colors.teal.shade200,
          ),
        ),
      ],
    );
  }

  Widget _buildSingleScreenLayout() {
    return _buildPanel(
      title: 'Single Screen',
      description: 'Content displayed on one screen',
      color: Colors.teal.shade100,
    );
  }

  Widget _buildPanel({
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      color: color,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(description),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে তিন ধরনের layout দেখানো হয়েছে:

1. Foldable device-এর separating display feature পাওয়া গেলে dual-panel layout।
2. সাধারণ বড় screen হলে দুইটি panel।
3. ছোট screen হলে single-panel layout।

গুরুত্বপূর্ণ:
এই উদাহরণটি foldable display feature শনাক্ত করার ধারণা শেখায়।
এটি hinge-এর সঠিক অবস্থান অনুযায়ী দুইটি display region-এর
নির্ভুল geometry তৈরি করে না। বাস্তব foldable layout-এর জন্য
DisplayFeature.bounds অনুযায়ী panel-এর position ও size হিসাব করতে হবে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MediaQuery.displayFeaturesOf(context)

   - বর্তমান Flutter view-এর display features পাওয়া যায়।
   - Fold, hinge এবং অন্যান্য display feature সম্পর্কে তথ্য দেয়।

2. DisplayFeature

   - Display-এর বিশেষ বৈশিষ্ট্য প্রকাশ করে।
   - এর মাধ্যমে feature-এর type, bounds এবং state জানা যায়।

3. DisplayFeatureType

   - Display feature-এর ধরন নির্ধারণ করে।
   - hinge: দুইটি display region-এর মধ্যে physical separating area।
   - fold: Foldable display-এর folding area।

4. feature.bounds

   - Display feature-এর অবস্থান ও আকার প্রকাশ করে।
   - Rect type-এর value প্রদান করে।
   - left, top, right, bottom, width এবং height পাওয়া যায়।

5. LayoutBuilder

   - Parent থেকে পাওয়া layout constraints অনুযায়ী layout নির্বাচন করে।
   - এখানে সাধারণ screen-এর width পরীক্ষা করা হয়েছে।

6. _buildDualScreenLayout()

   - Foldable display feature পাওয়া গেলে dual-panel layout তৈরি করে।

7. _buildWideLayout()

   - বড় screen-এর জন্য দুইটি panel তৈরি করে।

8. _buildSingleScreenLayout()

   - ছোট screen-এর জন্য একটি panel তৈরি করে।

9. _buildPanel()

   - Reusable panel UI তৈরি করে।
   - title, description এবং color গ্রহণ করে।

================================================================================
03. LEARNING TOPIC / FOLDABLE DUAL-SCREEN EXPLANATION
================================================================================

📌 Foldable Dual-Screen কী?

Foldable device এমন একটি device যার display ভাঁজ করা যায়।
কিছু device-এ hinge বা fold area-এর কারণে display একাধিক
অঞ্চলে বিভক্ত হতে পারে।

উদাহরণ:

- একটি panel-এ document list।
- অন্য panel-এ selected document details।
- একটি panel-এ email list।
- অন্য panel-এ email content।

📌 Foldable এবং Large Screen-এর পার্থক্য

Large Screen:
- শুধু screen width বেশি হতে পারে।
- কোনো hinge বা fold feature থাকা বাধ্যতামূলক নয়।

Foldable Screen:
- Display-তে hinge বা fold feature থাকতে পারে।
- Content layout করার সময় feature-এর অবস্থান বিবেচনা করতে হয়।

📌 DisplayFeature কী?

Flutter-এর DisplayFeature class display-এর বিশেষ physical
বা logical feature সম্পর্কে তথ্য দেয়।

এর গুরুত্বপূর্ণ তথ্য:

- bounds: feature-এর অবস্থান ও আকার।
- type: feature-এর ধরন।
- state: feature-এর বর্তমান অবস্থা।

📌 Hinge এবং Fold

Hinge:
- Display-এর দুইটি অংশের মধ্যে separating area হতে পারে।
- এই অঞ্চলের উপর গুরুত্বপূর্ণ content রাখা উচিত নয়।

Fold:
- Display-এর ভাঁজ হওয়ার অঞ্চল নির্দেশ করে।
- Layout তৈরির সময় এই অঞ্চল বিবেচনা করা প্রয়োজন।

📌 Adaptive Layout Decision

একটি adaptive application সাধারণত:

1. Display features পরীক্ষা করে।
2. Hinge বা fold আছে কি না নির্ধারণ করে।
3. Display region অনুযায়ী content সাজায়।
4. Foldable feature না থাকলে সাধারণ responsive layout ব্যবহার করে।

📌 গুরুত্বপূর্ণ বিষয়

`LayoutBuilder` শুধু parent constraints জানায়।
এটি নিজে থেকে hinge বা fold শনাক্ত করতে পারে না।

`MediaQuery.displayFeaturesOf(context)` display features
সম্পর্কে তথ্য দেয়।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. MediaQuery.displayFeaturesOf(BuildContext context)

   - বর্তমান view-এর display features প্রদান করে।
   - Return type: List<DisplayFeature>

2. DisplayFeature

   - Display-এর feature সম্পর্কে তথ্য রাখে।
   - গুরুত্বপূর্ণ properties:
     - bounds
     - type
     - state

3. DisplayFeatureType

   - Display feature-এর ধরন নির্দেশ করে।
   - গুরুত্বপূর্ণ values:
     - hinge
     - fold
     - cutout

4. DisplayFeatureState

   - Display feature-এর অবস্থা নির্দেশ করে।
   - Values:
     - unknown
     - posturespecific values depending on SDK

5. Rect

   - Rectangle-এর অবস্থান ও আকার প্রকাশ করে।
   - গুরুত্বপূর্ণ properties:
     - left
     - top
     - right
     - bottom
     - width
     - height

6. LayoutBuilder

   - Parent constraints অনুযায়ী widget তৈরি করে।
   - Important property:
     - builder

7. BoxConstraints

   - Parent-এর দেওয়া minimum ও maximum size constraints প্রকাশ করে।
   - গুরুত্বপূর্ণ properties:
     - minWidth
     - maxWidth
     - minHeight
     - maxHeight

================================================================================
05. RELATED API REFERENCE
================================================================================

1. MediaQuery

   - View-এর size, orientation, padding এবং display features
     সম্পর্কে তথ্য দেয়।

2. MediaQueryData

   - MediaQuery-এর মাধ্যমে পাওয়া view configuration data।

3. DisplayFeature

   - Hinge, fold এবং cutout-এর মতো display feature প্রকাশ করে।

4. DisplayFeatureType

   - Display feature-এর category নির্ধারণ করে।

5. DisplayFeatureState

   - Display feature-এর state প্রকাশ করে।

6. SafeArea

   - System UI-এর কারণে content যেন বাধাগ্রস্ত না হয়
     তা নিশ্চিত করতে সাহায্য করে।

7. LayoutBuilder

   - Parent constraints অনুযায়ী adaptive layout তৈরি করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Basic Practice

   - উদাহরণটি রান করুন।
   - Primary Panel এবং Secondary Panel পর্যবেক্ষণ করুন।
   - ছোট ও বড় window-তে পরীক্ষা করুন।

B. Display Feature Practice

   - MediaQuery.displayFeaturesOf(context) থেকে পাওয়া
     প্রতিটি DisplayFeature-এর type এবং bounds পরীক্ষা করুন।
   - Emulator বা supported foldable device-এ পরীক্ষা করুন।

C. Master-Detail Practice

   - Primary Panel-এ item list তৈরি করুন।
   - Secondary Panel-এ selected item-এর details দেখান।

D. Hinge-aware Layout Practice

   - feature.bounds ব্যবহার করে display-এর দুই পাশের
     available regions নির্ধারণ করুন।
   - Hinge-এর জায়গায় content প্রদর্শন করবেন না।

E. Fallback Practice

   - Foldable device না থাকলে single-screen layout দেখান।
   - বড় screen হলে দুইটি panel দেখান।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- MediaQuery
- MediaQueryData
- DisplayFeature
- DisplayFeatureType
- DisplayFeatureState
- Rect
- LayoutBuilder
- BoxConstraints
- SafeArea
- Row
- Column
- Expanded
- Container

================================================================================
08. PRACTICE TASKS
================================================================================

1. DisplayFeature কী এবং কেন ব্যবহার করা হয় ব্যাখ্যা করুন।
2. Hinge ও Fold-এর পার্থক্য লিখুন।
3. MediaQuery.displayFeaturesOf(context) ব্যবহার করুন।
4. DisplayFeature.bounds-এর properties পরীক্ষা করুন।
5. একটি Master-Detail dual-panel layout তৈরি করুন।
6. Hinge-এর অবস্থান বিবেচনা করে content layout করুন।
7. Foldable feature না থাকলে responsive fallback তৈরি করুন।
8. Emulator বা supported foldable device-এ layout পরীক্ষা করুন।

================================================================================
*/
