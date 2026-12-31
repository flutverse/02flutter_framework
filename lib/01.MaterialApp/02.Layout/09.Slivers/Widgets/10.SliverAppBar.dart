import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverAppBarPracticeApp());

class SliverAppBarPracticeApp extends StatelessWidget {
  const SliverAppBarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) => Scaffold(
          body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              floating: true,
              snap: true,
              expandedHeight: 220,
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
              title: const Text('SliverAppBar Practice'),
              actions: [
                IconButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Search action selected')),
                  ),
                  icon: const Icon(Icons.search),
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('Flexible space'),
                background: Container(
                  color: Colors.teal.shade300,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.layers,
                    size: 88,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('$index')),
                  title: Text('Scrollable item $index'),
                ),
                childCount: 30,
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

1. CustomScrollView sliver widgets-এর scrollable viewport তৈরি করে।
2. SliverAppBar scroll-aware app bar হিসেবে কাজ করে।
3. expandedHeight: 220 expanded header-এর height নির্ধারণ করে।
4. pinned: true হলে collapse হওয়ার পর toolbar top-এ থাকে।
5. floating: true হলে user scroll direction reverse করলে app bar দ্রুত ফিরে আসতে পারে।
6. snap: true হলে floating app bar scroll শেষে fully shown/hidden অবস্থায় snap করে।
7. flexibleSpace expanded area-তে background ও title দেখায়।
8. actions-এ search IconButton দেখানো হয়েছে।
9. SliverList app bar-এর নিচে scrollable item তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERAPPBAR
================================================================================

📌 SliverAppBar-এর কাজ:
   - CustomScrollView-এর মধ্যে scroll-aware Material app bar তৈরি করে।
   - Scroll করার সময় expand, collapse, pin, float, snap ও stretch behavior support করে।
   - Profile header, collapsing toolbar ও large/medium top app bar তৈরিতে ব্যবহার হয়।

📌 Widget type:
   - SliverAppBar একটি StatefulWidget।
   - এটি sliver persistent header-এর মাধ্যমে scroll interaction পরিচালনা করে।

📌 Main behavior properties:
   1. pinned false হলে app bar scroll-এর সঙ্গে viewport থেকে চলে যেতে পারে।
   2. pinned true হলে collapsed toolbar viewport-এর top-এ থাকে।
   3. floating true হলে reverse scroll direction-এ app bar দ্রুত appear করতে পারে।
   4. snap true হলে floating app bar fully expanded/collapsed state-এ snap করে।
   5. snap true হলে floating true হতে হবে।
   6. stretch true হলে overscroll-এর সময় app bar stretch করতে পারে।
   7. onStretchTrigger stretchTriggerOffset পূরণ হলে call হয়।

📌 FlexibleSpaceBar:
   - flexibleSpace property-তে সাধারণত FlexibleSpaceBar ব্যবহার হয়।
   - Expanded area-তে title, background, collapseMode ও stretchMode configure করা যায়।

📌 শেখার লক্ষ্য:
   - Pinned, floating, snap ও stretch behavior বোঝা।
   - Expanded/collapsed height configure করা।
   - FlexibleSpaceBar ব্যবহার করা।
   - SliverAppBar-এর Material styling ও semantics configure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERAPPBAR
================================================================================

SliverAppBar({
  Key? key,
  Widget? leading,
  bool automaticallyImplyLeading = true,
  Widget? title,
  List<Widget>? actions,
  bool automaticallyImplyActions = true,
  Widget? flexibleSpace,
  PreferredSizeWidget? bottom,
  double? elevation,
  double? scrolledUnderElevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  bool forceElevated = false,
  Color? backgroundColor,
  Color? foregroundColor,
  IconThemeData? iconTheme,
  IconThemeData? actionsIconTheme,
  bool primary = true,
  bool? centerTitle,
  bool excludeHeaderSemantics = false,
  double? titleSpacing,
  double? collapsedHeight,
  double? expandedHeight,
  bool floating = false,
  bool pinned = false,
  bool snap = false,
  bool stretch = false,
  double stretchTriggerOffset = 100.0,
  AsyncCallback? onStretchTrigger,
  ShapeBorder? shape,
  double toolbarHeight = kToolbarHeight,
  double? leadingWidth,
  TextStyle? toolbarTextStyle,
  TextStyle? titleTextStyle,
  SystemUiOverlayStyle? systemOverlayStyle,
  bool forceMaterialTransparency = false,
  bool useDefaultSemanticsOrder = true,
  Clip? clipBehavior,
  EdgeInsetsGeometry? actionsPadding,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. leading → Widget?
   - Title-এর আগে leading widget; সাধারণত back/menu button।

3. automaticallyImplyLeading → bool
   - Default true।
   - Leading widget না দিলে route/drawer অনুযায়ী leading action imply করে।

4. title → Widget?
   - App bar-এর প্রধান title।

5. actions → List<Widget>?
   - Trailing action widgets-এর list।

6. automaticallyImplyActions → bool
   - Default true।
   - Framework implied actions যোগ করবে কি না নির্ধারণ করে।

7. flexibleSpace → Widget?
   - Expanded/collapsed app bar area-র flexible content।

8. bottom → PreferredSizeWidget?
   - Toolbar-এর নিচে TabBar-এর মতো widget।

9. elevation → double?
   - App bar-এর Material elevation।
   - null হলে theme/default elevation ব্যবহার হয়।

10. scrolledUnderElevation → double?
    - Content app bar-এর নিচে scroll হলে elevation।

11. shadowColor → Color?
    - Material shadow color।

12. surfaceTintColor → Color?
    - Material surface tint color।

13. forceElevated → bool
    - Default false।
    - Content scroll under না করলেও elevation দেখায় কি না।

14. backgroundColor → Color?
    - App bar background color।

15. foregroundColor → Color?
    - Title ও icon-এর default foreground color।

16. iconTheme → IconThemeData?
    - Leading icon-এর theme।

17. actionsIconTheme → IconThemeData?
    - Actions icon-এর theme।

18. primary → bool
    - Default true।
    - Status bar-এর top system padding include করবে কি না।

19. centerTitle → bool?
    - Title center align হবে কি না।

20. excludeHeaderSemantics → bool
    - Default false।
    - Title-এর default header semantics exclude করবে কি না।

21. titleSpacing → double?
    - Leading ও title-এর মাঝের spacing।

22. collapsedHeight → double?
    - Collapsed app bar height override করে।
    - null হলে toolbarHeight ও bottom-এর layout অনুযায়ী height হয়।

23. expandedHeight → double?
    - Expanded app bar-এর maximum height।
    - flexibleSpace-এর জন্য সাধারণত নির্দিষ্ট করা হয়।

24. floating → bool
    - Default false।
    - Reverse scroll direction-এ app bar দ্রুত appear করতে পারে।

25. pinned → bool
    - Default false।
    - Collapsed toolbar top-এ visible রাখে।

26. snap → bool
    - Default false।
    - Floating app bar-কে fully expanded/collapsed state-এ snap করে।
    - floating true হতে হবে।

27. stretch → bool
    - Default false।
    - Overscroll-এর সময় app bar stretch করে।

28. stretchTriggerOffset → double
    - Default 100.0।
    - onStretchTrigger call হওয়ার জন্য required overscroll offset।

29. onStretchTrigger → AsyncCallback?
    - Stretch trigger offset অতিক্রম করলে asynchronous callback।

30. shape → ShapeBorder?
    - App bar Material-এর shape নির্ধারণ করে।

31. toolbarHeight → double
    - Default kToolbarHeight (56.0)।
    - Toolbar row-এর height।

32. leadingWidth → double?
    - Leading widget-এর width।

33. toolbarTextStyle → TextStyle?
    - Toolbar-এর non-title text style।

34. titleTextStyle → TextStyle?
    - Title text style।

35. systemOverlayStyle → SystemUiOverlayStyle?
    - Status bar/system overlay appearance।

36. forceMaterialTransparency → bool
    - Default false।
    - true হলে Material background/elevation transparent করে।

37. useDefaultSemanticsOrder → bool
    - Default true।
    - App bar-এর default semantics order ব্যবহার করবে কি না।

38. clipBehavior → Clip?
    - App bar child clipping behavior।

39. actionsPadding → EdgeInsetsGeometry?
    - Actions group-এর padding।

================================================================================
🇧🇩 4.1 SLIVERAPPBAR NAMED CONSTRUCTORS
================================================================================

1. SliverAppBar()
   - Small/default top app bar variant।
   - Default pinned false।

2. SliverAppBar.medium()
   - Material 3 medium top app bar।
   - Default pinned true।
   - Title expanded/collapsed state-এ medium layout অনুসরণ করে।

3. SliverAppBar.large()
   - Material 3 large top app bar।
   - Default pinned true।
   - Expanded অবস্থায় large title layout দেখায়।

📌 Named constructors-এর কিছু default value আলাদা; প্রয়োজন অনুযায়ী constructor বেছে নাও।

================================================================================
🇧🇩 4.2 FLEXIBLESPACEBAR – IMPORTANT API
================================================================================

FlexibleSpaceBar({
  Key? key,
  Widget? title,
  Widget? background,
  bool? centerTitle,
  CollapseMode collapseMode = CollapseMode.parallax,
  List<StretchMode> stretchModes = const [StretchMode.zoomBackground],
  EdgeInsetsGeometry? titlePadding,
  double expandedTitleScale = 1.5,
})

📌 Important properties:
   - title: Flexible area-র title।
   - background: Expanded area-র background।
   - centerTitle: Title center align হবে কি না।
   - collapseMode: Background collapse behavior।
   - stretchModes: Overscroll stretch behavior।
   - expandedTitleScale: Expanded title scale factor।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - SliverAppBar-সহ sliver widgets এক viewport-এ scroll করে।

2. AppBar
   - Non-sliver standard Material app bar।

3. FlexibleSpaceBar
   - Expanded app bar-এর title/background collapse animation পরিচালনা করে।

4. TabBar
   - SliverAppBar.bottom-এ tab navigation দেখায়।

5. SliverPersistentHeader
   - Custom pinned/floating header তৈরি করে।

6. NestedScrollView
   - Outer SliverAppBar ও inner scrollable coordinate করে।

7. SliverOverlapAbsorber
   - NestedScrollView header overlap absorb করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Pinned app bar

SliverAppBar(
  pinned: true,
  title: const Text('Pinned'),
);

📌 B. Floating app bar

SliverAppBar(
  floating: true,
  title: const Text('Floating'),
);

📌 C. Floating and snap

SliverAppBar(
  floating: true,
  snap: true,
  title: const Text('Snap'),
);

📌 D. Expanded flexible space

SliverAppBar(
  expandedHeight: 220,
  flexibleSpace: FlexibleSpaceBar(
    title: const Text('Expanded header'),
    background: Image.network(
      'https://picsum.photos/800/400',
      fit: BoxFit.cover,
    ),
  ),
);

📌 E. Stretch on overscroll

SliverAppBar(
  stretch: true,
  stretchTriggerOffset: 150,
  onStretchTrigger: () async {
    debugPrint('Stretch triggered');
  },
  flexibleSpace: const FlexibleSpaceBar(
    title: Text('Stretch header'),
  ),
);

📌 F. TabBar in SliverAppBar

SliverAppBar(
  pinned: true,
  title: const Text('Tabbed page'),
  bottom: const TabBar(
    tabs: [
      Tab(text: 'One'),
      Tab(text: 'Two'),
    ],
  ),
);

📌 G. Material 3 medium app bar

SliverAppBar.medium(
  title: const Text('Medium top app bar'),
);

📌 H. Material 3 large app bar

SliverAppBar.large(
  title: const Text('Large top app bar'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverAppBar
- FlexibleSpaceBar
- AppBar
- AppBarTheme
- AppBarThemeData
- SliverPersistentHeader
- SliverPersistentHeaderDelegate
- CustomScrollView
- NestedScrollView
- TabBar
- SliverOverlapAbsorber
- SystemUiOverlayStyle
- PreferredSizeWidget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SliverAppBar with pinned true.
2. Compare pinned and floating behavior.
3. Enable floating and snap together.
4. Try snap true while floating false and observe the assertion.
5. Add a FlexibleSpaceBar with background.
6. Change expandedHeight and collapsedHeight.
7. Add TabBar in the bottom property.
8. Enable stretch and implement onStretchTrigger.
9. Compare SliverAppBar.medium and SliverAppBar.large.
10. Use SliverAppBar inside NestedScrollView with overlap handling.

================================================================================
*/
