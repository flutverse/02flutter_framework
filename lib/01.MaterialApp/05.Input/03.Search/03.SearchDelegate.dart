import 'package:material_ui/material_ui.dart';

const List<String> _lessons = [
  'Flutter widgets',
  'Dart language',
  'Material design',
  'Cupertino widgets',
  'State management',
];

void main() => runApp(const SearchDelegatePracticeApp());

class SearchDelegatePracticeApp extends StatelessWidget {
  const SearchDelegatePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: SearchDelegatePracticePage(),
    );
  }
}

class SearchDelegatePracticePage extends StatefulWidget {
  const SearchDelegatePracticePage({super.key});

  @override
  State<SearchDelegatePracticePage> createState() =>
      _SearchDelegatePracticePageState();
}

class _SearchDelegatePracticePageState extends State<SearchDelegatePracticePage> {
  String? _selectedLesson;

  Future<void> _openSearch() async {
    final result = await showSearch<String?>(
      context: context,
      delegate: LessonSearchDelegate(_lessons),
    );

    if (!mounted || result == null) return;

    setState(() => _selectedLesson = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SearchDelegate Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              onPressed: _openSearch,
              icon: const Icon(Icons.search),
              label: const Text('Open search'),
            ),
            const SizedBox(height: 20),
            Text(_selectedLesson == null
                ? 'No lesson selected'
                : 'Selected: $_selectedLesson'),
          ],
        ),
      ),
    );
  }
}

class LessonSearchDelegate extends SearchDelegate<String?> {
  LessonSearchDelegate(this.lessons)
      : super(
          searchFieldLabel: 'Search lessons',
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.search,
        );

  final List<String> lessons;

  List<String> _matchingLessons() {
    final search = query.trim().toLowerCase();

    if (search.isEmpty) return lessons;

    return lessons
        .where((lesson) => lesson.toLowerCase().contains(search))
        .toList();
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          tooltip: 'Clear search',
          onPressed: () {
            query = '';
            showSuggestions(context);
          },
          icon: const Icon(Icons.clear),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      onPressed: () => close(context, null),
      icon: const BackButtonIcon(),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = _matchingLessons();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];

        return ListTile(
          leading: const Icon(Icons.lightbulb_outline),
          title: Text(suggestion),
          onTap: () {
            query = suggestion;
            showResults(context);
          },
        );
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = _matchingLessons();

    if (results.isEmpty) {
      return const Center(child: Text('No results found'));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final result = results[index];

        return ListTile(
          leading: const Icon(Icons.menu_book),
          title: Text(result),
          onTap: () => close(context, result),
        );
      },
    );
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      appBarTheme: const AppBarThemeData(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. showSearch<String>() SearchDelegate-এর জন্য full-screen search route push করে।
2. LessonSearchDelegate extends SearchDelegate<String>।
3. query current search text ধারণ করে।
4. buildActions AppBar-এর trailing clear action তৈরি করে।
5. buildLeading back/close action তৈরি করে।
6. buildSuggestions typing চলাকালে suggestions দেখায়।
7. buildResults submit করার পরে search results দেখায়।
8. showResults()/showSuggestions() body mode switch করে।
9. close(context, result) route close করে selected result ফেরত দেয়।
10. showSearch Future complete হলে caller selected result পায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – SEARCHDELEGATE<T>
================================================================================

📌 SearchDelegate কী?
   - Abstract delegate class; showSearch() search page-এর UI/content define করতে ব্যবহার করে।
   - এটি Widget নয়।
   - AppBar search field, actions, leading, suggestions ও results customize করে।

📌 Search page flow:
   1. showSearch() SearchDelegate route open করে।
   2. buildSuggestions() query typing-এর সময় call হয়।
   3. User suggestion tap করলে query update করো।
   4. showResults() results body দেখায়।
   5. buildResults() submitted query-এর results তৈরি করে।
   6. User result select করলে close(context, result) call করো।
   7. showSearch() Future result caller-এ return হয়।

📌 Important:
   1. SearchDelegate<T> abstract class।
   2. T হলো close() থেকে ফেরত দেওয়া result type।
   3. query getter/setter current query manage করে।
   4. buildActions/buildLeading optional return null হতে পারে।
   5. buildSuggestions/buildResults implement করতে হয়।
   6. buildBottom/buildFlexibleSpace optional AppBar customization।
   7. showResults/showSuggestions body transition করে।
   8. একটি SearchDelegate instance এক সময়ে একটি active showSearch-এর সঙ্গে associate হতে পারে।
   9. Reuse করার আগে previous search close হওয়া প্রয়োজন।
   10. Emoji/grapheme count-এর জন্য String.length নয়, characters package ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - SearchDelegate subclass তৈরি করা।
   - Suggestions/results আলাদা implement করা।
   - showSearch() result handle করা।
   - close/showResults/showSuggestions lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SEARCHDELEGATE<T>
================================================================================

📌 Constructor:

SearchDelegate<T>({
  String? searchFieldLabel,
  TextStyle? searchFieldStyle,
  InputDecorationTheme? searchFieldDecorationTheme,
  TextInputType? keyboardType,
  TextInputAction textInputAction = TextInputAction.search,
  bool autocorrect = true,
  bool enableSuggestions = true,
})

1. searchFieldLabel → String?
   - Search field empty থাকলে hint text।

2. searchFieldStyle → TextStyle?
   - Search field input text style।

3. searchFieldDecorationTheme → InputDecorationTheme?
   - Search field decoration theme।
   - searchFieldStyle-এর সঙ্গে একসঙ্গে non-null দেওয়া যাবে না।

4. keyboardType → TextInputType?
   - Search keyboard type।

5. textInputAction → TextInputAction
   - Default TextInputAction.search।

6. autocorrect → bool
   - Default true।

7. enableSuggestions → bool
   - Default true; keyboard suggestions enable করে।

📌 Abstract methods:

1. buildActions(BuildContext context) → List<Widget>?
   - Search query-এর পরে AppBar actions।

2. buildLeading(BuildContext context) → Widget?
   - Query-এর আগে AppBar leading widget।

3. buildResults(BuildContext context) → Widget
   - Submitted search result UI।

4. buildSuggestions(BuildContext context) → Widget
   - Typing-এর সময় suggestion UI।

================================================================================
🇧🇩 4.1 SEARCHDELEGATE – IMPORTANT PROPERTIES
================================================================================

1. query ↔ String
   - Current search query; getter/setter।

2. searchFieldLabel → String?
   - Empty search field hint।

3. searchFieldStyle → TextStyle?
   - Input text style।

4. searchFieldDecorationTheme → InputDecorationTheme?
   - Search input decoration।

5. keyboardType → TextInputType?
   - Keyboard layout।

6. textInputAction → TextInputAction
   - Keyboard action button।

7. autocorrect → bool
   - Auto-correction enable/disable।

8. enableSuggestions → bool
   - Keyboard suggestions enable/disable।

9. transitionAnimation → Animation<double>
   - Search route transition animation।

10. automaticallyImplyLeading ↔ bool?
    - AppBar leading automatically infer হবে কি না।

11. leadingWidth ↔ double?
    - AppBar leading width।

================================================================================
🇧🇩 4.2 SEARCHDELEGATE – OPTIONAL OVERRIDE METHODS
================================================================================

1. appBarTheme(BuildContext context) → ThemeData
   - Search page AppBar theme।

2. buildBottom(BuildContext context) → PreferredSizeWidget?
   - AppBar-এর নিচে bottom widget।

3. buildFlexibleSpace(BuildContext context) → Widget?
   - AppBar flexibleSpace widget।

4. dispose() → void
   - Delegate resources release করে।
   - Custom controller/listener create করলে override করে cleanup করো এবং super.dispose() call করো।

================================================================================
🇧🇩 4.3 SEARCHDELEGATE – IMPORTANT METHODS
================================================================================

1. showResults(BuildContext context) → void
   - Suggestions থেকে results body-তে switch করে।

2. showSuggestions(BuildContext context) → void
   - Results থেকে suggestions body-তে switch করে।

3. close(BuildContext context, T result) → void
   - Search route close করে result caller-এ ফেরত দেয়।

================================================================================
🇧🇩 4.4 SHOWSEARCH<T> – FUNCTION
================================================================================

Future<T?> showSearch<T>({
  required BuildContext context,
  required SearchDelegate<T> delegate,
  String? query = '',
  bool useRootNavigator = false,
  bool maintainState = false,
})

1. context → BuildContext
   - Required; Navigator access।

2. delegate → SearchDelegate<T>
   - Required; search page UI/content delegate।

3. query → String?
   - Initial query; default empty string।
   - null দিলে delegate.query initial value হিসেবে ব্যবহৃত হয়।

4. useRootNavigator → bool
   - Default false; root Navigator ব্যবহার করবে কি না।

5. maintainState → bool
   - Default false; route covered হলে state maintain করবে কি না।

📌 Return:
   - Future<T?>; close(context, result)-এর result ফেরত দেয়।
   - System back দিয়ে close হলে null return হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. showSearch<T>()
   - SearchDelegate route open করে।

2. SearchDelegate<T>
   - Search page content delegate।

3. SearchController
   - SearchAnchor-এর search controller; SearchDelegate-এর controller নয়।

4. SearchAnchor
   - Material 3 search view pattern।

5. SearchBar
   - Material 3 search input।

6. AppBar
   - Search page top bar।

7. TextInputAction
   - Keyboard action enum।

8. InputDecorationTheme
   - Search field decoration theme।

9. Navigator
   - Search route push/pop।

10. Animation<double>
    - Route transition animation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Open search and receive result

final result = await showSearch<String>(
  context: context,
  delegate: LessonSearchDelegate(lessons),
);

📌 B. Clear query

IconButton(
  onPressed: () {
    query = '';
    showSuggestions(context);
  },
  icon: const Icon(Icons.clear),
);

📌 C. Select suggestion

ListTile(
  title: Text(suggestion),
  onTap: () {
    query = suggestion;
    showResults(context);
  },
);

📌 D. Return result

ListTile(
  title: Text(result),
  onTap: () => close(context, result),
);

📌 E. Custom AppBar theme
   - appBarTheme(context) override করে search page AppBar style customize করো।

📌 F. Cache expensive results
   - buildResults একই query-এর জন্য একাধিকবার call হতে পারে।
   - Expensive result calculation cache করো।

📌 G. SearchDelegate vs SearchAnchor
   - SearchDelegate: showSearch() route, abstract delegate।
   - SearchAnchor: Material 3 anchored search view, SearchController-based।
   - New Material 3 search UI-তে SearchAnchor সাধারণত বেশি flexible।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SearchDelegate<T>
- showSearch<T>
- SearchAnchor
- SearchController
- SearchBar
- AppBar
- InputDecorationTheme
- TextInputAction
- Navigator
- Animation<double>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and open search.
2. Type a query and inspect suggestions.
3. Tap a suggestion and show results.
4. Add a clear query action.
5. Add a search result and close with a String result.
6. Receive the result from showSearch().
7. Override appBarTheme().
8. Add buildBottom() to the search AppBar.
9. Cache expensive results.
10. Compare SearchDelegate with SearchAnchor.

================================================================================
*/
