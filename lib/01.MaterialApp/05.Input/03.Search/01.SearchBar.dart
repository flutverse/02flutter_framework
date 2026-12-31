import 'package:flutter/material.dart';

void main() => runApp(const SearchBarPracticeApp());

class SearchBarPracticeApp extends StatelessWidget {
  const SearchBarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchBarPracticePage(),
    );
  }
}

class SearchBarPracticePage extends StatefulWidget {
  const SearchBarPracticePage({super.key});

  @override
  State<SearchBarPracticePage> createState() => _SearchBarPracticePageState();
}

class _SearchBarPracticePageState extends State<SearchBarPracticePage> {
  late final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SearchBar Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SearchBar(
              controller: _controller,
              hintText: 'Search lessons',
              leading: const Icon(Icons.search),
              trailing: [
                if (_controller.text.isNotEmpty)
                  IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                    icon: const Icon(Icons.close),
                  ),
                IconButton(
                  tooltip: 'Voice search',
                  onPressed: () {},
                  icon: const Icon(Icons.mic),
                ),
              ],
              onChanged: (value) => setState(() => _query = value),
              onSubmitted: (value) => setState(() => _query = value),
              constraints: const BoxConstraints(
                minHeight: 56,
                maxWidth: 520,
              ),
            ),
            const SizedBox(height: 20),
            Text(_query.isEmpty ? 'Enter a search term' : 'Searching: $_query'),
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

1. SearchBar একটি StatefulWidget; ভিতরে editable text field manage করে।
2. TextEditingController search text control করে।
3. hintText empty search field-এ hint দেখায়।
4. leading search icon দেখায়।
5. trailing Iterable<Widget> হিসেবে action icons দেখায়।
6. onChanged input change হলে query state update করে।
7. onSubmitted keyboard submit action-এর value দেয়।
8. constraints SearchBar-এর size limit করে।
9. Controller State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SEARCHBAR
================================================================================

📌 SearchBar কী?
   - Material 3 search input widget; দেখতে TextField-এর মতো।
   - এটি StatefulWidget।
   - Search text, focus, leading/trailing actions ও state-based Material appearance manage করে।

📌 Important behavior:
   1. controller optional; null হলে widget internal controller তৈরি/manage করে।
   2. focusNode optional; supplied FocusNode caller-এর ownership-এ থাকে।
   3. leading সাধারণত search icon বা navigation action।
   4. trailing optional Iterable<Widget>; সাধারণত 1–2 actions।
   5. onChanged user input change হলে call হয়।
   6. onSubmitted keyboard submit action হলে call হয়।
   7. SearchBar নিজে search route/suggestions view open করে না।
   8. SearchAnchor.builder-এর সঙ্গে SearchBar ব্যবহার করলে SearchController দিয়ে view open করা যায়।
   9. enabled false হলে interaction disabled।
   10. readOnly true হলে text edit করা যায় না।

📌 শেখার লক্ষ্য:
   - SearchBar constructor ও callbacks বোঝা।
   - Controller দিয়ে search text manage করা।
   - Leading/trailing actions তৈরি করা।
   - SearchBar ও SearchAnchor-এর relationship বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SEARCHBAR
================================================================================

📌 Constructor:

SearchBar({
  Key? key,
  TextEditingController? controller,
  FocusNode? focusNode,
  String? hintText,
  Widget? leading,
  Iterable<Widget>? trailing,
  GestureTapCallback? onTap,
  TapRegionCallback? onTapOutside,
  ValueChanged<String>? onChanged,
  ValueChanged<String>? onSubmitted,
  BoxConstraints? constraints,
  WidgetStateProperty<double?>? elevation,
  WidgetStateProperty<Color?>? backgroundColor,
  WidgetStateProperty<Color?>? shadowColor,
  WidgetStateProperty<Color?>? surfaceTintColor,
  WidgetStateProperty<Color?>? overlayColor,
  WidgetStateProperty<BorderSide?>? side,
  WidgetStateProperty<OutlinedBorder?>? shape,
  WidgetStateProperty<EdgeInsetsGeometry?>? padding,
  WidgetStateProperty<TextStyle?>? textStyle,
  WidgetStateProperty<TextStyle?>? hintStyle,
  TextCapitalization? textCapitalization,
  bool enabled = true,
  bool autoFocus = false,
  TextInputAction? textInputAction,
  TextInputType? keyboardType,
  EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
  EditableTextContextMenuBuilder? contextMenuBuilder,
  bool readOnly = false,
  SmartDashesType? smartDashesType,
  SmartQuotesType? smartQuotesType,
})

1. controller → TextEditingController?
   - Search input text/selection control করে।

2. focusNode → FocusNode?
   - Search field focus manage করে।

3. hintText → String?
   - Empty field-এর hint text।

4. leading → Widget?
   - Text field-এর আগে leading widget।

5. trailing → Iterable<Widget>?
   - Search bar-এর শেষে action widgets।

6. onTap → GestureTapCallback?
   - SearchBar tap হলে callback।

7. onTapOutside → TapRegionCallback?
   - SearchBar-এর বাইরে pointer tap হলে callback।

8. onChanged → ValueChanged<String>?
   - User input change callback।

9. onSubmitted → ValueChanged<String>?
   - User editing submit করলে callback।

10. constraints → BoxConstraints?
    - SearchBar size constraints।

11. elevation → WidgetStateProperty<double?>?
    - State-based Material elevation।

12. backgroundColor → WidgetStateProperty<Color?>?
    - State-based background fill।

13. shadowColor → WidgetStateProperty<Color?>?
    - State-based shadow color।

14. surfaceTintColor → WidgetStateProperty<Color?>?
    - Material surface tint।

15. overlayColor → WidgetStateProperty<Color?>?
    - Focus/hover/pressed overlay।

16. side → WidgetStateProperty<BorderSide?>?
    - State-based outline side।

17. shape → WidgetStateProperty<OutlinedBorder?>?
    - State-based shape।

18. padding → WidgetStateProperty<EdgeInsetsGeometry?>?
    - SearchBar content padding।

19. textStyle → WidgetStateProperty<TextStyle?>?
    - Input text style।

20. hintStyle → WidgetStateProperty<TextStyle?>?
    - Hint text style।

21. textCapitalization → TextCapitalization?
    - Input capitalization behavior।

22. enabled → bool
    - Default true; interaction enabled কি না।

23. autoFocus → bool
    - Default false; automatically focus request করবে কি না।

24. textInputAction → TextInputAction?
    - Keyboard action button।

25. keyboardType → TextInputType?
    - Virtual keyboard type।

26. scrollPadding → EdgeInsets
    - Field scroll into view হলে surrounding padding।

27. contextMenuBuilder → EditableTextContextMenuBuilder?
    - Text selection context menu build করে।

28. readOnly → bool
    - Default false; text edit করা যাবে কি না।

29. smartDashesType/smartQuotesType
    - Smart punctuation behavior।

================================================================================
🇧🇩 4.1 SEARCHBAR – IMPORTANT PROPERTIES
================================================================================

1. controller → TextEditingController?
2. focusNode → FocusNode?
3. hintText → String?
4. leading → Widget?
5. trailing → Iterable<Widget>?
6. constraints → BoxConstraints?
7. enabled → bool
8. autoFocus → bool
9. readOnly → bool
10. keyboardType → TextInputType?
11. textInputAction → TextInputAction?
12. backgroundColor → WidgetStateProperty<Color?>?
13. elevation → WidgetStateProperty<double?>?
14. overlayColor → WidgetStateProperty<Color?>?
15. shape → WidgetStateProperty<OutlinedBorder?>?
16. side → WidgetStateProperty<BorderSide?>?
17. padding → WidgetStateProperty<EdgeInsetsGeometry?>?
18. textStyle → WidgetStateProperty<TextStyle?>?
19. hintStyle → WidgetStateProperty<TextStyle?>?

================================================================================
🇧🇩 4.2 SEARCHBAR – IMPORTANT CALLBACKS
================================================================================

1. onTap()
   - SearchBar tap হলে call হয়।

2. onTapOutside(PointerDownEvent event)
   - SearchBar-এর বাইরে pointer down হলে call হয়।

3. onChanged(String value)
   - Text change হলে call হয়।

4. onSubmitted(String value)
   - Keyboard submit action হলে call হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SearchAnchor
   - SearchBar-এর সঙ্গে search view route manage করে।

2. SearchController
   - Search view open/close ও text control করে।

3. SearchView
   - Suggestions/results দেখানোর search view।

4. SearchBarTheme
   - SearchBar default theme override করে।

5. SearchViewTheme
   - SearchView appearance configure করে।

6. TextEditingController
   - Search text control করে।

7. FocusNode
   - Search field focus control করে।

8. TextField
   - Lower-level Material text input।

9. WidgetStateProperty
   - State-based color/style resolve করে।

10. Autocomplete
    - Text suggestions input pattern।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. SearchBar with SearchAnchor

SearchAnchor(
  builder: (context, controller) {
    return SearchBar(
      controller: controller,
      hintText: 'Search',
      leading: const Icon(Icons.search),
      onTap: controller.openView,
      onChanged: (_) => controller.openView(),
    );
  },
  suggestionsBuilder: (context, controller) {
    final query = controller.text.toLowerCase();

    return [
      for (final item in ['Dart', 'Flutter', 'Material'])
        if (item.toLowerCase().contains(query))
          ListTile(
            title: Text(item),
            onTap: () {
              controller.closeView(item);
            },
          ),
    ];
  },
);

📌 B. State-based background

SearchBar(
  backgroundColor: WidgetStateProperty.resolveWith((states) {
    if (states.contains(WidgetState.focused)) return Colors.teal.shade50;
    return Colors.white;
  }),
);

📌 C. Read-only search launcher

SearchBar(
  readOnly: true,
  onTap: () {
    // Open a dedicated search route/view.
  },
);

📌 D. Controller
   - Search text read/clear করতে controller ব্যবহার করো।
   - Externally created controller dispose করো।

📌 E. SearchBar vs TextField
   - SearchBar: Material 3 search-specific UI ও leading/trailing actions।
   - TextField: general text entry widget।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SearchBar
- SearchAnchor
- SearchController
- SearchView
- SearchBarTheme
- SearchViewTheme
- TextEditingController
- FocusNode
- TextField
- WidgetStateProperty
- Autocomplete

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and type a query.
2. Add a clear button in trailing.
3. Add a voice-search action.
4. Change SearchBar constraints and shape.
5. Configure focus/hover overlay colors.
6. Add a FocusNode and autofocus.
7. Use readOnly SearchBar as a route launcher.
8. Integrate SearchBar with SearchAnchor.
9. Build dynamic suggestions from controller.text.
10. Explain why SearchBar alone does not open a search view.

================================================================================
*/
