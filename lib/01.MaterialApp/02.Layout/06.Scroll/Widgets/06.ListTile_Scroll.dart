import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ListTileScrollPracticeApp());

class ListTileScrollPracticeApp extends StatelessWidget {
  const ListTileScrollPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ListTileScrollPage(),
    );
  }
}

class ListTileScrollPage extends StatefulWidget {
  const ListTileScrollPage({super.key});

  @override
  State<ListTileScrollPage> createState() => _ListTileScrollPageState();
}

class _ListTileScrollPageState extends State<ListTileScrollPage> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scrollable ListTile Practice')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: 30,
        itemBuilder: (context, index) {
          return ListTile(
            key: ValueKey(index),
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text('List item ${index + 1}'),
            subtitle: Text('Description for item ${index + 1}'),
            trailing: const Icon(Icons.chevron_right),
            selected: _selectedIndex == index,
            selectedTileColor: Colors.teal.shade50,
            onTap: () => setState(() => _selectedIndex = index),
          );
        },
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. ListTileScrollPage একটি StatefulWidget; selected index state ধরে রাখে।
3. ListView.builder 30টি ListTile প্রয়োজন অনুযায়ী তৈরি করে।
4. leading-এ CircleAvatar এবং trailing-এ chevron icon দেখানো হয়েছে।
5. title ও subtitle item-এর প্রধান ও অতিরিক্ত text দেখায়।
6. selected property current selected row highlight করে।
7. onTap selected index update করে setState() চালায়।
8. Scaffold-এর Material ancestor ListTile-এর ink ও tile color paint করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LISTTILE IN SCROLLABLE LIST
================================================================================

📌 ListTile-এর কাজ:
   - একটি fixed-height row তৈরি করে; সাধারণত title এবং optional leading/trailing
     widget থাকে।
   - এক থেকে তিন line text content দেখাতে পারে।
   - ListView, Drawer, Card ও Column-এর মধ্যে ব্যবহার করা হয়।

📌 Scrollable list-এর সঙ্গে সম্পর্ক:
   - ListTile নিজে scrollable নয়।
   - ListView scrolling ও lazy item creation পরিচালনা করে।
   - ListTile প্রতিটি row-এর visual content ও tap interaction পরিচালনা করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. title হলো প্রধান content; ব্যবহারিকভাবে title দেওয়া উচিত।
   2. subtitle optional; isThreeLine true হলে subtitle দিতে হবে।
   3. leading ও trailing optional।
   4. onTap/onLongPress tile interaction নিয়ন্ত্রণ করে।
   5. selected ও enabled আলাদা state।
   6. dense ও visualDensity tile-এর compactness প্রভাবিত করে।
   7. minTileHeight minimum tile height নির্ধারণ করে।
   8. titleAlignment leading/trailing-এর vertical alignment নির্ধারণ করে।
   9. ListTile-এর tileColor, selectedTileColor, focusColor ও hoverColor paint করার
      জন্য Material ancestor প্রয়োজন।
   10. অনেক ListTile-কে আলাদা Material দিয়ে wrap করা ব্যয়বহুল; common Material
       ancestor ব্যবহার করা ভালো।

📌 Accessibility:
   - Tappable leading/trailing control-এর hit target অন্তত 48 × 48 logical pixels
     হওয়া উচিত।
   - Material visual specification এবং accessibility target—দুটিই বিবেচনা করো।

📌 শেখার লক্ষ্য:
   - ListTile-এর leading/title/subtitle/trailing layout বোঝা।
   - Selection ও tap interaction তৈরি করা।
   - ListTile এবং ListView-এর দায়িত্ব আলাদা করা।
   - Accessibility ও Material ancestor requirement বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LISTTILE
================================================================================

ListTile({
  Key? key,
  Widget? leading,
  Widget? title,
  Widget? subtitle,
  Widget? trailing,
  bool? isThreeLine,
  bool? dense,
  VisualDensity? visualDensity,
  ShapeBorder? shape,
  ListTileStyle? style,
  Color? selectedColor,
  Color? iconColor,
  Color? textColor,
  TextStyle? titleTextStyle,
  TextStyle? subtitleTextStyle,
  TextStyle? leadingAndTrailingTextStyle,
  EdgeInsetsGeometry? contentPadding,
  bool enabled = true,
  GestureTapCallback? onTap,
  GestureLongPressCallback? onLongPress,
  ValueChanged<bool>? onFocusChange,
  MouseCursor? mouseCursor,
  bool selected = false,
  Color? focusColor,
  Color? hoverColor,
  Color? splashColor,
  FocusNode? focusNode,
  bool autofocus = false,
  Color? tileColor,
  Color? selectedTileColor,
  bool? enableFeedback,
  double? horizontalTitleGap,
  double? minVerticalPadding,
  double? minLeadingWidth,
  double? minTileHeight,
  ListTileTitleAlignment? titleAlignment,
  bool internalAddSemanticForOnTap = true,
  WidgetStatesController? statesController,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. leading → Widget?
   - Title-এর আগে leading content দেখায়।

3. title → Widget?
   - প্রধান content; সাধারণত Text।

4. subtitle → Widget?
   - Title-এর নিচে additional content দেখায়।

5. trailing → Widget?
   - Title-এর পরে trailing content দেখায়।

6. isThreeLine → bool?
   - Tile তিন line content-এর জন্য layout হবে কি না।
   - true হলে subtitle non-null হতে হবে।

7. dense → bool?
   - Compact vertical layout নির্ধারণ করে।

8. visualDensity → VisualDensity?
   - Horizontal ও vertical compactness নিয়ন্ত্রণ করে।

9. shape → ShapeBorder?
   - InkWell ও decoration-এর shape নির্ধারণ করে।

10. style → ListTileStyle?
    - Title font style-এর list/drawer appearance নির্ধারণ করে।

11. selectedColor → Color?
    - Selected tile-এর title ও icon color নির্ধারণ করে।

12. iconColor → Color?
    - Leading/trailing icon-এর default color।

13. textColor → Color?
    - Title, subtitle, leading ও trailing text-এর color।

14. titleTextStyle → TextStyle?
    - Title text style।

15. subtitleTextStyle → TextStyle?
    - Subtitle text style।

16. leadingAndTrailingTextStyle → TextStyle?
    - Leading ও trailing text style।

17. contentPadding → EdgeInsetsGeometry?
    - Tile-এর inner horizontal/vertical padding।

18. enabled → bool
    - Default true।
    - Tile interaction enabled কি না।

19. onTap → GestureTapCallback?
    - Tap callback।

20. onLongPress → GestureLongPressCallback?
    - Long-press callback।

21. onFocusChange → ValueChanged<bool>?
    - Focus state পরিবর্তনের callback।

22. mouseCursor → MouseCursor?
    - Pointer hover করলে cursor নির্ধারণ করে।

23. selected → bool
    - Default false।
    - Tile selected state নির্ধারণ করে।

24. focusColor → Color?
    - Focus অবস্থায় Material color।

25. hoverColor → Color?
    - Hover অবস্থায় Material color।

26. splashColor → Color?
    - Ink splash color।

27. focusNode → FocusNode?
    - Keyboard focus control করে।

28. autofocus → bool
    - Default false।
    - Initial focus নেওয়ার চেষ্টা করে।

29. tileColor → Color?
    - Unselected tile-এর background color।

30. selectedTileColor → Color?
    - Selected tile-এর background color।

31. enableFeedback → bool?
    - Acoustic/haptic feedback enable করে কি না।

32. horizontalTitleGap → double?
    - Leading/trailing এবং title area-এর horizontal gap।

33. minVerticalPadding → double?
    - Title/subtitle-এর উপরে ও নিচে minimum padding।

34. minLeadingWidth → double?
    - Leading widget-এর minimum width।

35. minTileHeight → double?
    - Tile-এর minimum height।

36. titleAlignment → ListTileTitleAlignment?
    - Leading/trailing-এর vertical alignment নির্ধারণ করে।

37. internalAddSemanticForOnTap → bool
    - Default true।
    - onTap থাকলে semantics-এ button role যোগ করার behavior নিয়ন্ত্রণ করে।

38. statesController → WidgetStatesController?
    - WidgetStates/interactive state externally control করতে ব্যবহৃত হয়।
    - পুরোনো MaterialStatesController একই type-এর deprecated alias; নতুন code-এ
      WidgetStatesController ব্যবহার করো।

================================================================================
🇧🇩 4.1 LISTTILETITLEALIGNMENT – ENUM VALUES
================================================================================

1. ListTileTitleAlignment.threeLine
   - Three-line tile-এ leading/trailing উপরের দিকে align করে; অন্যথায় title/subtitle
     group-এর সঙ্গে center alignment করে।
   - Material 3-এ default।

2. ListTileTitleAlignment.titleHeight
   - Title height-এর সঙ্গে leading/trailing alignment করে।
   - Material 2-এ default।

3. ListTileTitleAlignment.top
   - Title-এর top-এর সঙ্গে leading/trailing align করে।

4. ListTileTitleAlignment.center
   - Title/subtitle group-এর vertical center-এ align করে।

5. ListTileTitleAlignment.bottom
   - Title/subtitle group-এর bottom-এর সঙ্গে align করে।

================================================================================
🇧🇩 4.2 LISTTILESTYLE – ENUM VALUES
================================================================================

1. ListTileStyle.list
   - সাধারণ list tile style।

2. ListTileStyle.drawer
   - Drawer-এর জন্য list tile style।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ListTileTheme
   - Descendant ListTile-এর common visual configuration দেয়।

2. ListTileThemeData
   - ListTile theme properties ধারণ করে।

3. ListTile.divideTiles()
   - ListTile collection-এর মাঝে Divider insert করে।

4. Material
   - ListTile-এর tile/focus/hover/splash color paint করে।

5. ListView
   - ListTile-গুলোকে scrollable linear list-এ সাজায়।

6. CircleAvatar
   - Leading avatar দেখাতে ব্যবহৃত হয়।

7. Divider
   - ListTile-এর মাঝে horizontal separator আঁকে।

8. Card
   - কয়েকটি ListTile group করে surface তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic ListTile

const ListTile(
  leading: Icon(Icons.person),
  title: Text('User name'),
  subtitle: Text('user@example.com'),
  trailing: Icon(Icons.chevron_right),
);

📌 B. Interactive selected tile

ListTile(
  selected: isSelected,
  title: const Text('Settings'),
  leading: const Icon(Icons.settings),
  onTap: () => setState(() => isSelected = !isSelected),
);

📌 C. Three-line tile

const ListTile(
  isThreeLine: true,
  leading: CircleAvatar(child: Icon(Icons.person)),
  title: Text('User name'),
  subtitle: Text('First subtitle line\nSecond subtitle line'),
);

📌 D. Dense tile

const ListTile(
  dense: true,
  leading: Icon(Icons.info),
  title: Text('Compact item'),
  subtitle: Text('Additional information'),
);

📌 E. Custom title alignment

const ListTile(
  titleAlignment: ListTileTitleAlignment.top,
  leading: Icon(Icons.folder),
  title: Text('Documents'),
  subtitle: Text('Updated recently'),
);

📌 F. ListTile with Card

Card(
  child: ListTile(
    leading: const CircleAvatar(child: Icon(Icons.person)),
    title: const Text('Profile'),
    subtitle: const Text('View your profile'),
    onTap: () {},
  ),
);

📌 G. Divide a collection of ListTiles

ListView(
  children: ListTile.divideTiles(
    context: context,
    tiles: const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
      ListTile(title: Text('Three')),
    ],
  ).toList(),
);

📌 H. Scrollable ListTile list

ListView.builder(
  itemCount: 50,
  itemBuilder: (context, index) {
    return ListTile(
      leading: CircleAvatar(child: Text('$index')),
      title: Text('Item $index'),
      onTap: () {},
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ListTile
- ListTileTheme
- ListTileThemeData
- ListTileTitleAlignment
- ListTileStyle
- WidgetStatesController
- MaterialStatesController (deprecated alias)
- VisualDensity
- CircleAvatar
- ListView
- Card
- Divider
- InkWell
- FocusNode
- EdgeInsetsGeometry

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a ListTile with leading, title, subtitle and trailing.
2. Create 20 ListTile widgets inside ListView.builder.
3. Add onTap and selected state.
4. Compare dense true and false.
5. Use isThreeLine with a two-line subtitle.
6. Change titleAlignment values.
7. Add a CircleAvatar as leading.
8. Use ListTile.divideTiles() to add separators.
9. Apply ListTileThemeData to a group of tiles.
10. Test keyboard focus, hover, splash and accessibility target sizes.

================================================================================
*/
