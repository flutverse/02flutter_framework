import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AutocompletePracticeApp());

class AutocompletePracticeApp extends StatelessWidget {
  const AutocompletePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AutocompletePracticePage(),
    );
  }
}

class AutocompletePracticePage extends StatefulWidget {
  const AutocompletePracticePage({super.key});

  @override
  State<AutocompletePracticePage> createState() =>
      _AutocompletePracticePageState();
}

class _AutocompletePracticePageState extends State<AutocompletePracticePage> {
  static const List<String> _languages = [
    'Dart',
    'Flutter',
    'Kotlin',
    'Java',
    'Swift',
    'TypeScript',
    'Python',
  ];

  String _selected = 'Nothing selected';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Autocomplete Practice')),
      body: Center(
        child: SizedBox(
          width: 320,
          child: Autocomplete<String>(
            optionsBuilder: (textEditingValue) {
              final query = textEditingValue.text.trim().toLowerCase();

              if (query.isEmpty) {
                return const Iterable<String>.empty();
              }

              return _languages.where(
                (language) => language.toLowerCase().contains(query),
              );
            },
            displayStringForOption: (option) => option,
            optionsMaxHeight: 220,
            optionsViewOpenDirection: OptionsViewOpenDirection.down,
            onSelected: (option) {
              setState(() => _selected = option);
            },
            fieldViewBuilder: (
              context,
              textEditingController,
              focusNode,
              onFieldSubmitted,
            ) {
              return TextField(
                controller: textEditingController,
                focusNode: focusNode,
                onSubmitted: (_) => onFieldSubmitted(),
                decoration: const InputDecoration(
                  labelText: 'Programming language',
                  hintText: 'Type Flutter or Dart',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(8),
                  clipBehavior: Clip.antiAlias,
                  child: SizedBox(
                    width: 320,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        final option = options.elementAt(index);

                        return ListTile(
                          title: Text(option),
                          onTap: () => onSelected(option),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'Selected: $_selected',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Autocomplete<String> generic type হিসেবে String options ব্যবহার করে।
2. optionsBuilder current TextEditingValue পেয়ে matching options ফেরত দেয়।
3. Empty query হলে empty Iterable ফেরত দেওয়া হয়েছে।
4. displayStringForOption selected option-এর field text নির্ধারণ করে।
5. fieldViewBuilder provided TextEditingController ও FocusNode দিয়ে TextField তৈরি করে।
6. onFieldSubmitted() keyboard submit event-কে Autocomplete selection flow-তে forward করে।
7. optionsViewBuilder custom suggestion list তৈরি করে।
8. onSelected option select হলে parent state update করে।
9. optionsMaxHeight suggestion view-এর maximum height নির্ধারণ করে।
10. optionsViewOpenDirection suggestion list কোন দিকে open হবে তা নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – AUTOCOMPLETE
================================================================================

📌 Autocomplete কী?
   - User text enter করলে matching options দেখায় এবং user-কে একটি option select করতে সাহায্য করে।
   - এটি Material library-এর StatelessWidget।
   - Internally RawAutocomplete ব্যবহার করে state, focus ও option selection manage করে।

📌 Autocomplete flow:
   1. User field-এ text লেখে।
   2. optionsBuilder(TextEditingValue) call হয়।
   3. Matching options পাওয়া গেলে options view open হয়।
   4. optionsViewBuilder options render করে।
   5. User option select করলে onSelected callback চলে।
   6. displayStringForOption selected option-এর text field-এ দেখায়।

📌 Important:
   1. Autocomplete generic type T extends Object।
   2. optionsBuilder synchronous Iterable অথবা asynchronous FutureOr<Iterable<T>> দিতে পারে।
   3. Empty options দিলে options view বন্ধ থাকে।
   4. fieldViewBuilder-এ দেওয়া controller ও focusNode ব্যবহার করো।
   5. optionsViewBuilder custom dropdown/list UI তৈরি করে।
   6. focusNode/textEditingController external দিলে caller lifecycle manage করবে।
   7. optionsBuilder network call করলে debounce ও error handling বিবেচনা করো।
   8. Non-Material UI বা lower-level customization-এর জন্য RawAutocomplete ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - optionsBuilder দিয়ে filtering করা।
   - fieldViewBuilder দিয়ে input field customize করা।
   - optionsViewBuilder দিয়ে suggestion UI তৈরি করা।
   - Custom object ও asynchronous options ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – AUTOCOMPLETE
================================================================================

📌 Constructor:

const Autocomplete<T extends Object>({
  Key? key,
  required AutocompleteOptionsBuilder<T> optionsBuilder,
  AutocompleteOptionToString<T> displayStringForOption =
      RawAutocomplete.defaultStringForOption,
  AutocompleteFieldViewBuilder fieldViewBuilder =
      _defaultFieldViewBuilder,
  FocusNode? focusNode,
  AutocompleteOnSelected<T>? onSelected,
  double optionsMaxHeight = 200.0,
  AutocompleteOptionsViewBuilder<T>? optionsViewBuilder,
  OptionsViewOpenDirection optionsViewOpenDirection =
      OptionsViewOpenDirection.down,
  TextEditingController? textEditingController,
  TextEditingValue? initialValue,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. optionsBuilder → AutocompleteOptionsBuilder<T>
   - Required।
   - Current TextEditingValue থেকে selectable options ফেরত দেয়।
   - Return: FutureOr<Iterable<T>>।

3. displayStringForOption → AutocompleteOptionToString<T>
   - Default RawAutocomplete.defaultStringForOption।
   - Selected option-এর display text ফেরত দেয়।

4. fieldViewBuilder → AutocompleteFieldViewBuilder
   - Default field builder।
   - Input TextField/custom input widget তৈরি করে।

5. focusNode → FocusNode?
   - Input field-এর focus node।

6. onSelected → AutocompleteOnSelected<T>?
   - User option select করলে callback।

7. optionsMaxHeight → double
   - Default 200.0।
   - Default options view-এর maximum height।

8. optionsViewBuilder → AutocompleteOptionsViewBuilder<T>?
   - Custom options/suggestion view builder।

9. optionsViewOpenDirection → OptionsViewOpenDirection
   - Default down।
   - Options view উপরে নাকি নিচে open হবে।

10. textEditingController → TextEditingController?
    - Input field-এর text controller।

11. initialValue → TextEditingValue?
    - Initial input value।
    - External controller দিলে initialValue একসঙ্গে supply করো না।

================================================================================
🇧🇩 4.1 AUTOCOMPLETE – CALLBACK TYPES
================================================================================

1. AutocompleteOptionsBuilder<T>
   - FutureOr<Iterable<T>> Function(TextEditingValue textEditingValue)
   - Current input থেকে options তৈরি করে।

2. AutocompleteOptionToString<T>
   - String Function(T option)
   - Option-এর display string ফেরত দেয়।

3. AutocompleteFieldViewBuilder
   - Widget Function(
       BuildContext context,
       TextEditingController textEditingController,
       FocusNode focusNode,
       VoidCallback onFieldSubmitted,
     )
   - Input field তৈরি করে।

4. AutocompleteOptionsViewBuilder<T>
   - Widget Function(
       BuildContext context,
       AutocompleteOnSelected<T> onSelected,
       Iterable<T> options,
     )
   - Options UI তৈরি করে।

5. AutocompleteOnSelected<T>
   - void Function(T option)
   - Selected option callback।

================================================================================
🇧🇩 4.2 OPTIONSVIEWOPENDIRECTION – ENUM VALUES
================================================================================

1. OptionsViewOpenDirection.down
   - Input field-এর নিচে options view open করে।

2. OptionsViewOpenDirection.up
   - Input field-এর উপরে options view open করে।

================================================================================
🇧🇩 4.3 AUTOCOMPLETE – RELATED STATE/API
================================================================================

1. RawAutocomplete<T>
   - Autocomplete-এর lower-level stateful implementation।

2. AutocompleteHighlightedOption
   - Keyboard navigation-এ currently highlighted option index access করতে পারে।

3. TextEditingController
   - Input text control করে।

4. FocusNode
   - Input focus control করে।

5. TextEditingValue
   - Text, selection ও composing state ধারণ করে।

📌 RawAutocomplete-এর detailed state/controller behavior আলাদা API reference-এ পড়ো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RawAutocomplete
   - Lower-level autocomplete implementation।

2. TextField
   - Material input field।

3. TextEditingController
   - Text/selection controller।

4. FocusNode
   - Focus management।

5. TextEditingValue
   - Current input/selection state।

6. AutocompleteHighlightedOption
   - Keyboard-highlighted option index।

7. OptionsViewOpenDirection
   - Options popup direction enum।

8. Material
   - Suggestion popup surface/elevation।

9. ListView
   - Suggestion list layout।

10. TextInputFormatter
    - Input text filtering/formatting।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Prefix matching

optionsBuilder: (value) {
  return options.where(
    (option) => option.toLowerCase().startsWith(
      value.text.toLowerCase(),
    ),
  );
},

📌 B. Case-insensitive contains matching

optionsBuilder: (value) {
  final query = value.text.toLowerCase();
  return options.where(
    (option) => option.toLowerCase().contains(query),
  );
},

📌 C. Custom object

class City {
  const City(this.name, this.country);
  final String name;
  final String country;
}

   - Autocomplete<City> ব্যবহার করো।
   - displayStringForOption দিয়ে city name দেখাও।
   - optionsViewBuilder-এ country-সহ custom ListTile তৈরি করো।

📌 D. Asynchronous options
   - optionsBuilder async করে remote suggestions fetch করা যায়।
   - Debounce, loading, error ও stale response handling implement করো।

📌 E. Keyboard navigation
   - ArrowUp/ArrowDown দিয়ে highlighted option change করো।
   - Enter দিয়ে selected option submit করো।

📌 F. Custom field
   - fieldViewBuilder-এ controller/focusNode connect করে CupertinoTextField বা custom input
     তৈরি করা যায়।

📌 G. Custom options direction
   - optionsViewOpenDirection: OptionsViewOpenDirection.up দিয়ে upward popup পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Autocomplete<T>
- RawAutocomplete<T>
- AutocompleteHighlightedOption
- AutocompleteOptionsBuilder<T>
- AutocompleteFieldViewBuilder
- AutocompleteOptionsViewBuilder<T>
- AutocompleteOptionToString<T>
- AutocompleteOnSelected<T>
- OptionsViewOpenDirection
- TextEditingController
- FocusNode
- TextEditingValue
- TextField

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and search for Flutter.
2. Change contains matching to startsWith matching.
3. Return an empty list for an empty query.
4. Change optionsMaxHeight.
5. Change optionsViewOpenDirection to up.
6. Create a custom optionsViewBuilder.
7. Create a custom fieldViewBuilder.
8. Use a custom data class such as City or User.
9. Load options asynchronously with debounce and error handling.
10. Build an accessible autocomplete search field with keyboard navigation.

================================================================================
*/
