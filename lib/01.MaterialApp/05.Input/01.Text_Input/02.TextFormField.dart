import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextFormFieldPracticeApp());

class TextFormFieldPracticeApp extends StatelessWidget {
  const TextFormFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TextFormFieldPracticePage(),
    );
  }
}

class TextFormFieldPracticePage extends StatefulWidget {
  const TextFormFieldPracticePage({super.key});

  @override
  State<TextFormFieldPracticePage> createState() =>
      _TextFormFieldPracticePageState();
}

class _TextFormFieldPracticePageState extends State<TextFormFieldPracticePage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  String? _savedEmail;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState;

    if (form == null || !form.validate()) return;

    form.save();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved: $_savedEmail')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextFormField Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'name@example.com',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                validator: (value) {
                  final email = value?.trim() ?? '';

                  if (email.isEmpty) return 'Email is required';
                  if (!email.contains('@')) return 'Enter a valid email';

                  return null;
                },
                onSaved: (value) => _savedEmail = value?.trim(),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submit,
                child: const Text('Validate and Save'),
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

1. Form widget একাধিক FormField-এর state group করে।
2. GlobalKey<FormState> দিয়ে FormState access করা হয়।
3. TextFormField TextField-কে FormField<String>-এর সঙ্গে integrate করে।
4. validator invalid হলে error String, valid হলে null return করে।
5. FormState.validate() সব descendant FormField validate করে।
6. FormState.save() প্রতিটি FormField-এর onSaved callback call করে।
7. TextEditingController input text access করে।
8. Controller State.dispose()-এ dispose করা হয়েছে।
9. Controller দেওয়া হয়েছে, তাই initialValue দেওয়া হয়নি।
10. SnackBar saved value দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TEXTFORMFIELD
================================================================================

📌 TextFormField কী?
   - FormField<String> wrapper, যার ভিতরে TextField থাকে।
   - Text input-এর সঙ্গে validation, save, reset ও autovalidation integrate করে।
   - এটি StatefulWidget/FormField implementation-এর অংশ।

📌 Important behavior:
   1. Form ancestor থাকলে FormState দিয়ে একাধিক field validate/save/reset করা যায়।
   2. Form ancestor বাধ্যতামূলক নয়; GlobalKey<FormFieldState> দিয়ে individual field control করা যায়।
   3. validator valid হলে null, invalid হলে error message return করে।
   4. onSaved FormState.save() call হলে execute হয়।
   5. onReset field reset হলে call হয়।
   6. autovalidateMode validation timing control করে।
   7. forceErrorText externally error message set করতে পারে।
   8. controller দিলে initialValue অবশ্যই null থাকতে হবে।
   9. controller না দিলে initialValue internal controller initialize করে।
   10. Lazy scrollable-এর মধ্যে field থাকলে controller-এর lifecycle scrolling parent-এর বাইরে manage করো।

📌 শেখার লক্ষ্য:
   - TextFormField ও TextField-এর পার্থক্য বোঝা।
   - Form/FormState lifecycle বোঝা।
   - validator/onSaved/onReset ব্যবহার করা।
   - controller ও initialValue rules বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTFORMFIELD
================================================================================

📌 Common constructor parameters:

TextFormField({
  Key? key,
  Object groupId = EditableText,
  TextEditingController? controller,
  String? initialValue,
  FocusNode? focusNode,
  InputDecoration? decoration = const InputDecoration(),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextStyle? style,
  TextAlign textAlign = TextAlign.start,
  bool readOnly = false,
  bool? showCursor,
  bool autofocus = false,
  bool obscureText = false,
  int? maxLines = 1,
  int? minLines,
  bool expands = false,
  int? maxLength,
  ValueChanged<String>? onChanged,
  FormFieldSetter<String>? onSaved,
  FormFieldValidator<String>? validator,
  AutovalidateMode? autovalidateMode,
  String? forceErrorText,
  VoidCallback? onTap,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onFieldSubmitted,
  ...
})

📌 Note:
   - TextFormField TextField-এর অনেক constructor parameter forward করে।
   - এখানে FormField-specific ও commonly used parameters দেখানো হয়েছে; এটি full signature নয়।

1. controller → TextEditingController?
   - Text value/selection control করে।

2. initialValue → String?
   - Controller না থাকলে initial text set করে।

3. validator → FormFieldValidator<String>?
   - Input validate করে; invalid হলে error String, valid হলে null।

4. onSaved → FormFieldSetter<String>?
   - FormState.save() হলে current value দেয়।

5. onReset → VoidCallback?
   - Form reset হলে callback।

6. autovalidateMode → AutovalidateMode?
   - Validation কখন automatically run হবে।

7. forceErrorText → String?
   - External error message force করে; validator result override করতে পারে।

8. decoration → InputDecoration?
   - Label, hint, border, helper/error/counter configure করে।

9. onChanged → ValueChanged<String>?
   - Text change callback।

10. enabled → bool?
    - Field enabled/disabled।

================================================================================
🇧🇩 4.1 TEXTFORMFIELD – IMPORTANT FORM PROPERTIES
================================================================================

1. validator → FormFieldValidator<String>?
2. onSaved → FormFieldSetter<String>?
3. onReset → VoidCallback?
4. autovalidateMode → AutovalidateMode?
5. forceErrorText → String?
6. initialValue → String?
7. controller → TextEditingController?
8. enabled → bool?
9. decoration → InputDecoration?
10. restorationId → String?

📌 TextField থেকে inherited/forwarded properties:
   - keyboardType, textInputAction, textCapitalization
   - style, textAlign, textDirection, readOnly
   - obscureText, maxLines, minLines, expands, maxLength
   - inputFormatters, onChanged, onEditingComplete, onSubmitted
   - focusNode, cursorColor, scrollController, scrollPhysics
   - autofillHints, contextMenuBuilder, spellCheckConfiguration
   - selectionControls, magnifierConfiguration, contentInsertionConfiguration

================================================================================
🇧🇩 4.2 AUTOVALIDATEMODE – ENUM
================================================================================

1. AutovalidateMode.disabled
   - Automatic validation বন্ধ।

2. AutovalidateMode.always
   - Always automatically validate।

3. AutovalidateMode.onUserInteraction
   - User interaction-এর পরে validate।

4. AutovalidateMode.onUnfocus
   - Field focus হারালে validate।

📌 Default disabled।

================================================================================
🇧🇩 4.3 FORMFIELDSTATE – IMPORTANT PROPERTIES AND METHODS
================================================================================

📌 Important properties:

1. value → T?
   - Current field value।

2. errorText → String?
   - Current validation error।

3. hasError → bool
   - Error আছে কি না।

4. isValid → bool
   - Last validation result।

📌 Important methods:

1. didChange(T? value) → void
   - Field value change notify করে।

2. validate() → bool
   - Field validator run করে।

3. save() → void
   - onSaved callback call করে।

4. reset() → void
   - Initial value-এ reset করে।

5. setValue(T? value) → void
   - Internal field value update করে।

================================================================================
🇧🇩 4.4 FORMSTATE – IMPORTANT METHODS
================================================================================

1. validate() → bool
   - All descendant fields validate করে; সব valid হলে true।

2. validateGranularly() → Set<FormFieldState<Object?>>
   - Invalid fields-এর state set ফেরত দেয়।

3. save() → void
   - All descendant fields-এর onSaved callback call করে।

4. reset() → void
   - All descendant fields reset করে।

📌 Flutter core FormState-এ saveAndValidate() method নেই; validate() ও save() আলাদাভাবে call করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - Multiple FormField-এর state group করে।

2. FormState
   - Form-level validate/save/reset methods।

3. FormField<T>
   - Generic form field base widget।

4. FormFieldState<T>
   - Individual field state।

5. TextField
   - Underlying text input widget।

6. TextEditingController
   - Text value control করে।

7. InputDecoration
   - Text field decoration।

8. AutovalidateMode
   - Validation timing enum।

9. FormFieldValidator<T>
   - Validation callback typedef।

10. FormFieldSetter<T>
    - Save callback typedef।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Required validation

TextFormField(
  validator: (value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required field';
    }
    return null;
  },
);

📌 B. Autovalidation

TextFormField(
  autovalidateMode: AutovalidateMode.onUserInteraction,
  validator: (value) =>
      value == null || value.isEmpty ? 'Required' : null,
);

📌 C. External error

TextFormField(
  forceErrorText: hasServerError ? 'Email already exists' : null,
);

📌 D. Save/reset

final formKey = GlobalKey<FormState>();

Form(
  key: formKey,
  child: Column(
    children: [
      TextFormField(onSaved: (value) => debugPrint('Saved value: $value')),
      ElevatedButton(
        onPressed: () {
          if (formKey.currentState!.validate()) {
            formKey.currentState!.save();
          }
        },
        child: const Text('Save'),
      ),
      TextButton(
        onPressed: () => formKey.currentState!.reset(),
        child: const Text('Reset'),
      ),
    ],
  ),
);

📌 E. Controller rule
   - controller ও initialValue একসঙ্গে non-null দেওয়া যাবে না।
   - Controller dispose করতে হবে।

📌 F. TextField vs TextFormField
   - TextField: direct editing।
   - TextFormField: FormField integration ও validation lifecycle।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextFormField
- TextField
- Form
- FormState
- FormField<T>
- FormFieldState<T>
- TextEditingController
- InputDecoration
- AutovalidateMode
- FormFieldValidator<T>
- FormFieldSetter<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and submit an empty email.
2. Add email format validation.
3. Add password confirmation validation.
4. Use AutovalidateMode.onUserInteraction.
5. Use forceErrorText for a simulated server error.
6. Add a second TextFormField.
7. Save all values with FormState.save().
8. Reset all fields with FormState.reset().
9. Compare controller and initialValue.
10. Explain FormState versus FormFieldState.

================================================================================
*/
