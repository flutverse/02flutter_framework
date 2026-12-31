import 'package:flutter/material.dart';

const List<String> _lessons = [
  'Flutter widgets',
  'Dart language',
  'Material design',
  'Cupertino widgets',
  'State management',
];

void main() => runApp(const SearchAnchorPracticeApp());

class SearchAnchorPracticeApp extends StatelessWidget {
  const SearchAnchorPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchAnchorPracticePage(),
    );
  }
}

class SearchAnchorPracticePage extends StatefulWidget {
  const SearchAnchorPracticePage({super.key});

  @override
  State<SearchAnchorPracticePage> createState() =>
      _SearchAnchorPracticePageState();
}

class _SearchAnchorPracticePageState extends State<SearchAnchorPracticePage> {
  late final SearchController _searchController = SearchController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SearchAnchor Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SearchAnchor(
              searchController: _searchController,
              isFullScreen: false,
              viewHintText: 'Search lessons',
              viewOnOpen: () {},
              viewOnClose: () {},
              builder: (context, controller) {
                return SearchBar(
                  controller: controller,
                  hintText: 'Search lessons',
                  leading: const Icon(Icons.search),
                  onTap: controller.openView,
                  onChanged: (_) => controller.openView(),
                );
              },
              suggestionsBuilder: (context, controller) {
                final query = controller.text.trim().toLowerCase();

                final results = _lessons.where(
                  (lesson) => lesson.toLowerCase().contains(query),
                );

                return results.map(
                  (lesson) => ListTile(
                    leading: const Icon(Icons.menu_book),
                    title: Text(lesson),
                    onTap: () {
                      controller.closeView(lesson);
                      setState(() {});
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Text(
              _searchController.text.isEmpty
                  ? 'No lesson selected'
                  : 'Selected: ${_searchController.text}',
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. SearchAnchor search view route ও suggestion flow manage করে।
2. SearchController search text এবং view open/close state control করে।
3. builder anchor widget হিসেবে SearchBar তৈরি করে।
4. SearchBar.onTap/onChanged controller.openView() call করে।
5. suggestionsBuilder current controller.text থেকে matching items return করে।
6. ListTile tap হলে controller.closeView(selectedText) search view close করে এবং text set করে।
7. viewOnOpen/viewOnClose search view lifecycle callbacks।
8. External SearchController State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SEARCHANCHOR
================================================================================

📌 SearchAnchor কী?
   - Material search view route manage করে।
   - Search field ও dynamic suggestions/results একসঙ্গে provide করে।
   - এটি StatefulWidget।
   - SearchController দিয়ে search text ও view lifecycle control করা যায়।

📌 Important behavior:
   1. builder ও suggestionsBuilder required।
   2. builder anchor widget তৈরি করে; সাধারণত SearchBar/IconButton/Icon।
   3. suggestionsBuilder current SearchController পায়।
   4. suggestionsBuilder FutureOr<Iterable<Widget>> return করতে পারে।
   5. SearchController.openView() search route open করে।
   6. SearchController.closeView([selectedText]) route close করে এবং optional selected text set করে।
   7. viewBuilder default suggestions ListView replace করতে পারে।
   8. isFullScreen null হলে mobile-এ সাধারণত full-screen, অন্য platform-এ anchored size।
   9. shrinkWrap search view content height behavior control করে।
   10. External SearchController দিলে owner-এর dispose করতে হবে।

📌 শেখার লক্ষ্য:
   - SearchAnchor ও SearchBar-এর relationship বোঝা।
   - SearchController open/close methods ব্যবহার করা।
   - Dynamic/async suggestions তৈরি করা।
   - SearchAnchor.bar factory ও custom viewBuilder বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SEARCHANCHOR
================================================================================

📌 Constructor:

SearchAnchor({
  Key? key,
  bool? isFullScreen,
  SearchController? searchController,
  ViewBuilder? viewBuilder,
  Widget? viewLeading,
  Iterable<Widget>? viewTrailing,
  String? viewHintText,
  Color? viewBackgroundColor,
  double? viewElevation,
  Color? viewSurfaceTintColor,
  BorderSide? viewSide,
  OutlinedBorder? viewShape,
  EdgeInsetsGeometry? viewBarPadding,
  double? headerHeight,
  TextStyle? headerTextStyle,
  TextStyle? headerHintStyle,
  Color? dividerColor,
  BoxConstraints? viewConstraints,
  EdgeInsetsGeometry? viewPadding,
  bool? shrinkWrap,
  TextCapitalization? textCapitalization,
  ValueChanged<String>? viewOnChanged,
  ValueChanged<String>? viewOnSubmitted,
  VoidCallback? viewOnClose,
  VoidCallback? viewOnOpen,
  required SearchAnchorChildBuilder builder,
  required SuggestionsBuilder suggestionsBuilder,
  TextInputAction? textInputAction,
  TextInputType? keyboardType,
  bool enabled = true,
  SmartDashesType? smartDashesType,
  SmartQuotesType? smartQuotesType,
})

1. isFullScreen → bool?
   - Search view full-screen হবে কি না।
   - null হলে platform default।

2. searchController → SearchController?
   - Search view/text externally control করে।
   - null হলে internal controller create হয়।

3. viewBuilder → ViewBuilder?
   - Suggestion list-এর custom view layout।

4. viewLeading/viewTrailing
   - Search view header-এর leading/trailing widgets।

5. viewHintText → String?
   - Search view field hint।

6. viewBackgroundColor → Color?
   - Search view background color।

7. viewElevation → double?
   - Search view Material elevation।

8. viewSurfaceTintColor → Color?
   - Search view surface tint।

9. viewSide → BorderSide?
   - Search view outline।

10. viewShape → OutlinedBorder?
    - Search view Material shape।

11. viewBarPadding → EdgeInsetsGeometry?
    - Search view search bar padding।

12. headerHeight → double?
    - Search view header height।

13. headerTextStyle/headerHintStyle
    - Search text/hint styles।

14. dividerColor → Color?
    - Header/list divider color।

15. viewConstraints → BoxConstraints?
    - Search view size constraints।

16. viewPadding → EdgeInsetsGeometry?
    - Search view content padding।

17. shrinkWrap → bool?
    - Suggestion content অনুযায়ী view height shrink করবে কি না।

18. textCapitalization → TextCapitalization?
    - Search keyboard capitalization।

19. viewOnChanged(String value)
    - Search view text change callback।

20. viewOnSubmitted(String value)
    - Search view submit callback।

21. viewOnClose()
    - Search view close callback।

22. viewOnOpen()
    - Search view open callback।

23. builder → SearchAnchorChildBuilder
    - Required; anchor widget build করে।

24. suggestionsBuilder → SuggestionsBuilder
    - Required; suggestion widgets return করে।

25. textInputAction/keyboardType
    - Search keyboard configuration।

26. enabled → bool
    - Search interaction enable/disable।

27. smartDashesType/smartQuotesType
    - Smart punctuation behavior।

================================================================================
🇧🇩 4.1 SEARCHANCHOR.BAR – FACTORY CONSTRUCTOR
================================================================================

SearchAnchor.bar({
  Widget? barLeading,
  Iterable<Widget>? barTrailing,
  String? barHintText,
  GestureTapCallback? onTap,
  ValueChanged<String>? onSubmitted,
  ValueChanged<String>? onChanged,
  VoidCallback? onClose,
  VoidCallback? onOpen,
  WidgetStateProperty<double?>? barElevation,
  WidgetStateProperty<Color?>? barBackgroundColor,
  WidgetStateProperty<Color?>? barOverlayColor,
  WidgetStateProperty<BorderSide?>? barSide,
  WidgetStateProperty<OutlinedBorder?>? barShape,
  WidgetStateProperty<EdgeInsetsGeometry?>? barPadding,
  EdgeInsetsGeometry? viewBarPadding,
  WidgetStateProperty<TextStyle?>? barTextStyle,
  WidgetStateProperty<TextStyle?>? barHintStyle,
  ViewBuilder? viewBuilder,
  Widget? viewLeading,
  Iterable<Widget>? viewTrailing,
  String? viewHintText,
  Color? viewBackgroundColor,
  double? viewElevation,
  BorderSide? viewSide,
  OutlinedBorder? viewShape,
  ...
  required SuggestionsBuilder suggestionsBuilder,
})

📌 কাজ:
   - Default SearchBar anchor তৈরি করে।
   - bar* parameters anchor SearchBar configure করে।
   - view* parameters opened search view configure করে।
   - Custom builder-এর প্রয়োজন কমায়।

================================================================================
🇧🇩 4.2 SEARCHCONTROLLER – IMPORTANT PROPERTIES
================================================================================

1. text → String
   - Current search text।

2. value → TextEditingValue
   - Text/selection/composing state।

3. selection → TextSelection
   - Current selection range।

4. isAttached → bool
   - SearchAnchor-এর সঙ্গে controller attached কি না।

5. isOpen → bool
   - Search view open কি না।
   - Controller attached না থাকলে access করা যাবে না।

6. hasListeners → bool
   - ChangeNotifier listeners আছে কি না।

================================================================================
🇧🇩 4.3 SEARCHCONTROLLER – IMPORTANT METHODS
================================================================================

1. SearchController() 
   - Controller তৈরি করে।

2. openView() → void
   - Associated SearchAnchor search view open করে।

3. closeView([String? selectedText]) → void
   - Search view close করে।
   - selectedText দিলে controller.text update করে।

4. clear() → void
   - Search text clear করে; TextEditingController থেকে inherited।

5. addListener(VoidCallback listener) → void
   - Text/open-close related value changes observe করতে listener add করে।

6. removeListener(VoidCallback listener) → void
   - Listener remove করে।

7. dispose() → void
   - Controller resources release করে।

================================================================================
🇧🇩 4.4 RELATED CALLBACK TYPES
================================================================================

1. SearchAnchorChildBuilder
   - Widget Function(BuildContext context, SearchController controller)

2. SuggestionsBuilder
   - FutureOr<Iterable<Widget>> Function(
       BuildContext context,
       SearchController controller,
     )

3. ViewBuilder
   - Widget Function(Iterable<Widget> suggestions)

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SearchBar
   - SearchAnchor-এর anchor input widget।

2. SearchController
   - Search text/view control করে।

3. SearchView
   - Suggestions/results display surface।

4. SearchBarTheme
   - SearchBar appearance theme।

5. SearchViewTheme
   - Search view appearance theme।

6. TextEditingController
   - SearchController-এর superclass।

7. Autocomplete
   - Text input suggestions pattern।

8. Overlay/Route
   - Search view navigation/overlay implementation।

9. SuggestionsBuilder
   - Suggestion callback typedef।

10. SearchAnchorChildBuilder
    - Anchor builder typedef।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Use SearchAnchor.bar

SearchAnchor.bar(
  barHintText: 'Search lessons',
  suggestionsBuilder: (context, controller) {
    return [
      ListTile(
        title: const Text('Flutter'),
        onTap: () => controller.closeView('Flutter'),
      ),
    ];
  },
);

📌 B. Open from another widget

IconButton(
  onPressed: searchController.openView,
  icon: const Icon(Icons.search),
);

📌 C. Close and select

controller.closeView('Selected item');

📌 D. Async suggestions

SearchAnchor(
  builder: (context, controller) => SearchBar(
    controller: controller,
    onTap: controller.openView,
    onChanged: (_) => controller.openView(),
  ),
  suggestionsBuilder: (context, controller) async {
    // Replace with debounced API search.
    return const <Widget>[];
  },
);

📌 E. Custom viewBuilder
   - Default ListView-এর বদলে GridView/custom layout তৈরি করো।
   - Search suggestions iterable render করো।

📌 F. Controller lifecycle
   - External SearchController owner State-এ dispose করো।
   - Internal controller হলে SearchAnchor নিজে manage করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SearchAnchor
- SearchAnchor.bar
- SearchController
- SearchBar
- SearchView
- SearchBarTheme
- SearchViewTheme
- SearchAnchorChildBuilder
- SuggestionsBuilder
- ViewBuilder
- TextEditingController
- WidgetStateProperty

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and open the search view.
2. Search for Flutter and inspect suggestions.
3. Select a suggestion and close the view.
4. Add an external SearchController.
5. Open the search view from an IconButton.
6. Change isFullScreen true/false.
7. Change viewConstraints and shrinkWrap.
8. Use SearchAnchor.bar.
9. Create async suggestions with debounce.
10. Replace the default suggestions list with a custom viewBuilder.

================================================================================
*/
