import 'package:material_ui/material_ui.dart';

const List<String> _languages = [
  'Dart',
  'Flutter',
  'Material',
  'Widgets',
  'Cupertino',
  'Firebase',
];

void main() => runApp(const AutocompletePracticeApp());

class AutocompletePracticeApp extends StatelessWidget {
  const AutocompletePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: AutocompletePracticePage(),
    );
  }
}

class AutocompletePracticePage extends StatelessWidget {
  const AutocompletePracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Autocomplete Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Autocomplete<String>(
          optionsBuilder: (textEditingValue) {
            final query = textEditingValue.text.trim().toLowerCase();

            if (query.isEmpty) return const Iterable<String>.empty();

            return _languages.where(
              (item) => item.toLowerCase().contains(query),
            );
          },
          displayStringForOption: (option) => option,
          onSelected: (option) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Selected: $option')),
            );
          },
          optionsMaxHeight: 220,
          optionsViewOpenDirection: OptionsViewOpenDirection.down,
          fieldViewBuilder: (
            context,
            controller,
            focusNode,
            onFieldSubmitted,
          ) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              onSubmitted: (_) => onFieldSubmitted(),
              decoration: const InputDecoration(
                labelText: 'Technology',
                hintText: 'Type Flutter, Dart...',
                border: OutlineInputBorder(),
              ),
            );
          },
          optionsViewBuilder: (context, onSelected, options) {
            final highlightedIndex = AutocompleteHighlightedOption.of(context);

            return Align(
              alignment: Alignment.topLeft,
              child: Material(
                elevation: 4,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 220),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (context, index) {
                      final option = options.elementAt(index);
                      final highlighted = index == highlightedIndex;

                      return ListTile(
                        selected: highlighted,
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
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Autocomplete<String> option type String নির্ধারণ করে।
2. optionsBuilder current TextEditingValue থেকে matching options ফেরত দেয়।
3. Empty query হলে empty Iterable return হয়।
4. displayStringForOption selected option-এর text নির্ধারণ করে।
5. fieldViewBuilder provided controller ও focusNode দিয়ে TextField তৈরি করে।
6. onFieldSubmitted callback keyboard action-এর submit flow trigger করে।
7. optionsViewBuilder suggestion list UI তৈরি করে।
8. AutocompleteHighlightedOption.of(context) keyboard-highlighted option index দেয়।
9. onSelected user-selected option callback দেয়।
10. optionsViewOpenDirection suggestion overlay কোন দিকে open হবে তা নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – AUTOCOMPLETE
================================================================================

📌 Autocomplete কী?
   - User text input-এর ভিত্তিতে selectable suggestions দেখায়।
   - এটি StatelessWidget wrapper; underlying RawAutocomplete stateful।
   - Material-styled default field/options UI provide করে।

📌 Important behavior:
   1. optionsBuilder required।
   2. optionsBuilder current TextEditingValue পায়।
   3. Options empty হলে suggestion overlay বন্ধ থাকে।
   4. Option select করলে overlay close হয় এবং field text update হয়।
   5. Field focus হারালে overlay close হয়।
   6. displayStringForOption selected object-এর displayed string নির্ধারণ করে।
   7. fieldViewBuilder custom input field তৈরি করে।
   8. optionsViewBuilder custom options overlay তৈরি করে।
   9. optionsViewOpenDirection up/down overlay direction control করে।
   10. Custom option type ব্যবহার করলে equality/hashCode সঠিকভাবে implement করো।

📌 শেখার লক্ষ্য:
   - optionsBuilder ও displayStringForOption বোঝা।
   - Custom field/options view তৈরি করা।
   - Keyboard highlight/selection বোঝা।
   - Autocomplete ও RawAutocomplete-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – AUTOCOMPLETE<T>
================================================================================

📌 Constructor:

Autocomplete<T extends Object>({
  Key? key,
  required AutocompleteOptionsBuilder<T> optionsBuilder,
  AutocompleteOptionToString<T> displayStringForOption =
      RawAutocomplete.defaultStringForOption,
  AutocompleteFieldViewBuilder fieldViewBuilder = _defaultFieldViewBuilder,
  FocusNode? focusNode,
  AutocompleteOnSelected<T>? onSelected,
  double optionsMaxHeight = 200.0,
  AutocompleteOptionsViewBuilder<T>? optionsViewBuilder,
  OptionsViewOpenDirection optionsViewOpenDirection =
      OptionsViewOpenDirection.down,
  TextEditingController? textEditingController,
  TextEditingValue? initialValue,
})

1. optionsBuilder → AutocompleteOptionsBuilder<T>
   - Required।
   - Current TextEditingValue থেকে options return করে।

2. displayStringForOption → AutocompleteOptionToString<T>
   - Default RawAutocomplete.defaultStringForOption।
   - Selected option field-এ কীভাবে display হবে তা নির্ধারণ করে।

3. fieldViewBuilder → AutocompleteFieldViewBuilder
   - Default Material text field builder।
   - Custom TextField/TextFormField তৈরি করে।

4. focusNode → FocusNode?
   - Field-এর focus node।
   - নিজে দিলে textEditingController-ও দিতে হবে।

5. onSelected → AutocompleteOnSelected<T>?
   - User option select করলে callback।

6. optionsMaxHeight → double
   - Default 200.0।
   - Default options view-এর maximum height; custom view নিজে constraints manage করে।

7. optionsViewBuilder → AutocompleteOptionsViewBuilder<T>?
   - Custom suggestions overlay builder।

8. optionsViewOpenDirection → OptionsViewOpenDirection
   - Default down।

9. textEditingController → TextEditingController?
   - Field text control করে।
   - focusNode দিলে এটিও provide করতে হবে।

10. initialValue → TextEditingValue?
    - Initial text/selection value।
    - textEditingController-এর সঙ্গে একসঙ্গে non-null দেওয়া যাবে না।

================================================================================
🇧🇩 4.1 AUTOCOMPLETE – IMPORTANT CALLBACK TYPES
================================================================================

1. AutocompleteOptionsBuilder<T>
   - FutureOr<Iterable<T>> Function(TextEditingValue textEditingValue)
   - Current input অনুযায়ী options return করে; async options-ও support করে।

2. AutocompleteOptionToString<T>
   - String Function(T option)
   - Option-এর display string return করে।

3. AutocompleteOnSelected<T>
   - void Function(T option)
   - Selected option callback।

4. AutocompleteFieldViewBuilder
   - Widget Function(
       BuildContext context,
       TextEditingController textEditingController,
       FocusNode focusNode,
       VoidCallback onFieldSubmitted,
     )
   - Input field widget build করে।

5. AutocompleteOptionsViewBuilder<T>
   - Widget Function(
       BuildContext context,
       AutocompleteOnSelected<T> onSelected,
       Iterable<T> options,
     )
   - Options overlay widget build করে।

================================================================================
🇧🇩 4.2 OPTIONSVIEWOPENDIRECTION – ENUM
================================================================================

1. OptionsViewOpenDirection.down
   - Field-এর নিচে options overlay open করে।
   - Default value।

2. OptionsViewOpenDirection.up
   - Field-এর উপরে options overlay open করে।

================================================================================
🇧🇩 4.3 AUTOCOMPLETEHIGHLIGHTEDOPTION
================================================================================

AutocompleteHighlightedOption.of(BuildContext context) → int

📌 কাজ:
   - Keyboard navigation-এর current highlighted option index দেয়।
   - Custom optionsViewBuilder-এ selected/highlighted row style করতে ব্যবহার হয়।
   - Keyboard up/down navigation-এর visual feedback দেখাতে সাহায্য করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RawAutocomplete<T>
   - Lower-level autocomplete state/overlay implementation।

2. AutocompleteHighlightedOption
   - Keyboard-highlighted option index access করে।

3. TextEditingController
   - Input text control করে।

4. FocusNode
   - Input focus control করে।

5. TextEditingValue
   - Current text/selection/composing value।

6. TextField
   - Material input field।

7. TextFormField
   - Form-enabled input field।

8. Overlay
   - Suggestions floating overlay-তে দেখায়।

9. OptionsViewOpenDirection
   - Overlay open direction enum।

10. ListTile
    - Suggestion row UI।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Use the default options view

Autocomplete<String>(
  optionsBuilder: (value) {
    return _languages.where(
      (item) => item.toLowerCase().contains(value.text.toLowerCase()),
    );
  },
);

📌 B. Initial value

Autocomplete<String>(
  initialValue: const TextEditingValue(text: 'Fl'),
  optionsBuilder: (value) => _languages.where(
    (item) => item.toLowerCase().contains(value.text.toLowerCase()),
  ),
);

📌 C. Open options upward

Autocomplete<String>(
  optionsViewOpenDirection: OptionsViewOpenDirection.up,
  optionsBuilder: (value) => _languages,
);

📌 D. Async options

Autocomplete<String>(
  optionsBuilder: (value) async {
    // Replace with debounced network/database search.
    return _languages.where(
      (item) => item.toLowerCase().contains(value.text.toLowerCase()),
    );
  },
);

📌 E. Custom object
   - Create a model class with display name and identifier।
   - Implement == and hashCode।
   - Use displayStringForOption to display its name।

📌 F. Keyboard highlight
   - optionsViewBuilder-এ AutocompleteHighlightedOption.of(context) ব্যবহার করো।
   - Highlighted row-এর background/selected style update করো।

📌 G. Controller rule
   - textEditingController ও focusNode একসঙ্গে provide করো।
   - initialValue-এর সঙ্গে controller একসঙ্গে non-null দিও না।
   - External controller/focus node dispose করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Autocomplete<T>
- RawAutocomplete<T>
- AutocompleteHighlightedOption
- AutocompleteOptionsBuilder<T>
- AutocompleteOptionToString<T>
- AutocompleteOnSelected<T>
- AutocompleteFieldViewBuilder
- AutocompleteOptionsViewBuilder<T>
- TextEditingController
- FocusNode
- TextEditingValue
- OptionsViewOpenDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and search for Flutter.
2. Change the optionsBuilder filtering rule.
3. Use the default options view.
4. Create a custom optionsViewBuilder.
5. Highlight the keyboard-selected option.
6. Open options upward.
7. Add an initialValue.
8. Use an external TextEditingController and FocusNode.
9. Build autocomplete for a custom model type.
10. Create an async optionsBuilder with debounce and error handling.

================================================================================
*/
