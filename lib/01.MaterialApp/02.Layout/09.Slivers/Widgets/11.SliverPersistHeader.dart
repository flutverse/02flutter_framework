import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverPersistentHeaderPracticeApp());

class SliverPersistentHeaderPracticeApp extends StatelessWidget {
  const SliverPersistentHeaderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverPersistentHeader Practice'),
              pinned: true,
            ),
            SliverPersistentHeader(
              delegate: _SectionHeaderDelegate(
                title: 'Persistent section header',
                color: Colors.teal,
              ),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('$index')),
                  title: Text('List item $index'),
                ),
                childCount: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _SectionHeaderDelegate({
    required this.title,
    required this.color,
  });

  final String title;
  final Color color;

  @override
  double get minExtent => 60;

  @override
  double get maxExtent => 140;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final progress = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0).toDouble();

    return Material(
      color: Color.lerp(color, Colors.black, progress),
      elevation: overlapsContent ? 4 : 0,
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _SectionHeaderDelegate oldDelegate) {
    return oldDelegate.title != title || oldDelegate.color != color;
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CustomScrollView একটি sliver-based scrollable viewport তৈরি করে।
2. SliverPersistentHeader custom delegate দিয়ে header layout নেয়।
3. _SectionHeaderDelegate-এর minExtent 60 এবং maxExtent 140।
4. shrinkOffset scroll-এর সঙ্গে বাড়ে; এর মাধ্যমে header-এর color পরিবর্তন হয়।
5. overlapsContent true হলে header elevation 4 হয়।
6. pinned: true হলে header minimum extent-এ পৌঁছানোর পর top-এ থাকে।
7. shouldRebuild delegate-এর title বা color পরিবর্তিত হলে true ফেরত দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERPERSISTENTHEADER
================================================================================

📌 SliverPersistentHeader-এর কাজ:
   - Scroll-এর সঙ্গে shrink/expand হওয়া custom header তৈরি করে।
   - Header-এর minimum ও maximum extent এবং build behavior delegate দিয়ে নিয়ন্ত্রণ করা হয়।
   - Sticky section title, grouped list header ও custom collapsing header তৈরিতে ব্যবহার হয়।

📌 Widget relationship:
   SliverPersistentHeader
     └── SliverPersistentHeaderDelegate
           ├── minExtent
           ├── maxExtent
           ├── build()
           └── shouldRebuild()

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. delegate required।
   2. pinned default false।
   3. floating default false।
   4. pinned true হলে header minExtent-এ পৌঁছানোর পর viewport-এর start-এ থাকে।
   5. floating true হলে user scroll direction reverse করলে header দ্রুত আবার expand হয়।
   6. pinned ও floating একসঙ্গে true হতে পারে।
   7. SliverPersistentHeader constructor-এ snap parameter নেই; delegate-এর
      snapConfiguration দিয়ে floating header snap করা যায়।
   8. Delegate-এর maxExtent অবশ্যই minExtent-এর সমান বা বড় হতে হবে।
   9. shrinkOffset সাধারণত 0 থেকে maxExtent - minExtent পর্যন্ত পরিবর্তিত হয়।
   10. shouldRebuild পুরোনো delegate-এর সঙ্গে নতুন configuration তুলনা করে।

📌 Delegate build parameters:
   - context: Current BuildContext।
   - shrinkOffset: Header কতটা shrink হয়েছে।
   - overlapsContent: Header content-এর উপর overlap করছে কি না।

📌 শেখার লক্ষ্য:
   - Custom header delegate তৈরি করা।
   - minExtent ও maxExtent configure করা।
   - shrinkOffset দিয়ে responsive header build করা।
   - pinned, floating ও snap behavior বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERPERSISTENTHEADER
================================================================================

SliverPersistentHeader({
  Key? key,
  required SliverPersistentHeaderDelegate delegate,
  bool pinned = false,
  bool floating = false,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. delegate
   - Type: SliverPersistentHeaderDelegate
   - Required।
   - Header-এর min/max extent, child build ও rebuild behavior নির্ধারণ করে।

3. pinned
   - Type: bool
   - Default false।
   - Header minimum extent-এ পৌঁছানোর পর viewport-এর start-এ pinned রাখে।

4. floating
   - Type: bool
   - Default false।
   - Scroll direction reverse হলে header দ্রুত আবার visible/expand করে।

================================================================================
🇧🇩 4.1 SLIVERPERSISTENTHEADERDELEGATE – ABSTRACT CLASS
================================================================================

abstract class SliverPersistentHeaderDelegate {
  const SliverPersistentHeaderDelegate();

  double get minExtent;

  double get maxExtent;

  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  );

  bool shouldRebuild(
    covariant SliverPersistentHeaderDelegate oldDelegate,
  );

  FloatingHeaderSnapConfiguration? get snapConfiguration;

  OverScrollHeaderStretchConfiguration? get stretchConfiguration;

  PersistentHeaderShowOnScreenConfiguration? get showOnScreenConfiguration;

  TickerProvider? get vsync;
}

📌 Required overrides:

1. minExtent → double
   - Header-এর minimum main-axis extent।

2. maxExtent → double
   - Header-এর maximum main-axis extent।

3. build(context, shrinkOffset, overlapsContent) → Widget
   - Current scroll state অনুযায়ী header child তৈরি করে।

4. shouldRebuild(oldDelegate) → bool
   - নতুন delegate-এর configuration পুরোনো delegate থেকে meaningfully আলাদা হলে true।

📌 Optional overrides:

5. snapConfiguration → FloatingHeaderSnapConfiguration?
   - Floating header snap animation configure করে।
   - Default null; null হলে floating header snap করে না।

6. stretchConfiguration → OverScrollHeaderStretchConfiguration?
   - Overscroll stretch trigger callback ও threshold configure করে।

7. showOnScreenConfiguration → PersistentHeaderShowOnScreenConfiguration?
   - showOnScreen request এলে pinned/floating header কীভাবে respond করবে তা configure করে।

8. vsync → TickerProvider?
   - Header size animation-এর ticker provider।
   - Header floating এবং snapConfiguration অথবা showOnScreenConfiguration non-null হলে vsync non-null দিতে হবে।

================================================================================
🇧🇩 4.2 FLOATINGHEADERSNAPCONFIGURATION
================================================================================

FloatingHeaderSnapConfiguration({
  Curve curve = Curves.ease,
  Duration duration = const Duration(milliseconds: 300),
})

📌 Properties:

1. curve → Curve
   - Snap animation curve।

2. duration → Duration
   - Snap animation duration।

📌 Delegate override:

@override
FloatingHeaderSnapConfiguration? get snapConfiguration =>
    const FloatingHeaderSnapConfiguration();

📌 Snap configuration কার্যকর করতে delegate-এর vsync-এ TickerProvider দিতে হবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - SliverPersistentHeader-সহ sliver widgets এক viewport-এ scroll করে।

2. SliverAppBar
   - Prebuilt expandable, pinned, floating ও stretch app bar।

3. SliverPersistentHeaderDelegate
   - Custom header-এর layout ও behavior configure করে।

4. FloatingHeaderSnapConfiguration
   - Floating header snap animation configure করে।

5. OverScrollHeaderStretchConfiguration
   - Header stretch callback ও threshold configure করে।

6. PersistentHeaderShowOnScreenConfiguration
   - showOnScreen behavior configure করে।

7. SliverList
   - Header-এর পরে lazy linear list তৈরি করে।

8. SliverFloatingHeader
   - Simpler floating header use case-এর জন্য newer dedicated widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed-height sticky header

SliverPersistentHeader(
  pinned: true,
  delegate: _FixedHeaderDelegate(),
);

// Delegate:
class _FixedHeaderDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 56;

  @override
  double get maxExtent => 56;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return const ColoredBox(
      color: Colors.teal,
      child: Center(child: Text('Sticky header')),
    );
  }

  @override
  bool shouldRebuild(covariant _FixedHeaderDelegate oldDelegate) => false;
}

📌 B. Expandable header

SliverPersistentHeader(
  pinned: true,
  delegate: _ExpandableHeaderDelegate(),
);

// Delegate minExtent 60 এবং maxExtent 160 নির্ধারণ করে।

📌 C. Floating header

SliverPersistentHeader(
  floating: true,
  delegate: _SectionHeaderDelegate(
    title: 'Floating header',
    color: Colors.teal,
  ),
);

📌 D. Pinned and floating header

SliverPersistentHeader(
  pinned: true,
  floating: true,
  delegate: _SectionHeaderDelegate(
    title: 'Pinned and floating',
    color: Colors.teal,
  ),
);

📌 E. Snap floating header
   - Delegate-এর snapConfiguration-এ FloatingHeaderSnapConfiguration ফেরত দাও।
   - Delegate-এর vsync-এ State-এর TickerProvider দাও।

📌 F. Rebuild when configuration changes
   - Delegate-এ title/color/extent fields রাখো।
   - shouldRebuild-এ পুরোনো delegate-এর সঙ্গে সব relevant field compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverPersistentHeader
- SliverPersistentHeaderDelegate
- FloatingHeaderSnapConfiguration
- OverScrollHeaderStretchConfiguration
- PersistentHeaderShowOnScreenConfiguration
- TickerProvider
- SingleTickerProviderStateMixin
- CustomScrollView
- SliverAppBar
- SliverList
- SliverFloatingHeader

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a delegate with minExtent 60 and maxExtent 140.
2. Use shrinkOffset to change header color.
3. Use overlapsContent to add elevation.
4. Compare pinned true and false.
5. Compare floating true and false.
6. Combine pinned and floating.
7. Implement snapConfiguration and vsync.
8. Update delegate fields and test shouldRebuild.
9. Compare SliverPersistentHeader with SliverAppBar.
10. Compare SliverPersistentHeader with SliverFloatingHeader.

================================================================================
*/
