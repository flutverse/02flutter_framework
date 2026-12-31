import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TextFormFieldPracticeApp());

class TextFormFieldPracticeApp extends StatelessWidget {
  const TextFormFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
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

class _TextFormFieldPracticePageState
    extends State<TextFormFieldPracticePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String _email = '';

  void _submitForm() {
    final form = _formKey.currentState;

    if (form == null || !form.validate()) return;

    form.save();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved email: $_email')),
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
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'name@example.com',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.email],
                validator: (value) {
                  final email = value?.trim() ?? '';

                  if (email.isEmpty) return 'Email is required';
                  if (!email.contains('@')) return 'Enter a valid email';

                  return null;
                },
                onSaved: (value) => _email = value?.trim() ?? '',
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _submitForm,
                child: const Text('Validate and save'),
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

1. Form widget descendant FormField-গুলোকে group করে।
2. GlobalKey<FormState> দিয়ে FormState access করা হয়।
3. TextFormField হলো FormField<String>-এর Material text input integration।
4. validator value validate করে; null মানে valid, String মানে error message।
5. FormState.validate() সব registered field validate করে।
6. FormState.save() valid/registered fields-এর onSaved callback চালায়।
7. autovalidateMode.onUserInteraction user interaction-এর পরে validation চালায়।
8. TextFormField-এর onSaved callback validated email state-এ store করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TEXTFORMFIELD
================================================================================

📌 TextFormField কী?
   - Form integration-সহ Material text input widget।
   - এটি FormField<String> ভিত্তিক StatefulWidget।
   - TextField-এর input UI ব্যবহার করে এবং validator/onSaved/reset lifecycle Form-এর সঙ্গে connect করে।

📌 TextField বনাম TextFormField:
   - TextField: standalone text input; built-in Form validator/save lifecycle নেই।
   - TextFormField: FormField<String>; validator, onSaved, reset ও autovalidation support করে।

📌 Important Form flow:
   1. Form widget তৈরি করো।
   2. GlobalKey<FormState> দিয়ে FormState access করো।
   3. TextFormField-এ validator configure করো।
   4. FormState.validate() call করো।
   5. Validation pass হলে FormState.save() call করো।
   6. FormState.reset() দিয়ে field values reset করো।

📌 Important:
   1. validator null ফেরত দিলে field valid।
   2. validator non-null String ফেরত দিলে error দেখায়।
   3. onSaved validate/save flow-তে execute হয়।
   4. initialValue ও controller একসঙ্গে supply করা যায় না।
   5. External TextEditingController দিলে owner-কে dispose করতে হবে।
   6. autovalidateMode validation কখন run হবে তা নির্ধারণ করে।
   7. forceErrorText দিয়ে externally controlled error দেখানো যায়।
   8. FormState.validate() সব descendant FormField validate করে।

📌 শেখার লক্ষ্য:
   - Form ও TextFormField connect করা।
   - Validator লিখে input validation করা।
   - FormState.validate/save/reset ব্যবহার করা।
   - AutovalidateMode ও field lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTFORMFIELD
================================================================================

📌 Constructor-এর গুরুত্বপূর্ণ parameters:

TextFormField({
  Key? key,
  String? initialValue,
  TextEditingController? controller,
  FocusNode? focusNode,
  InputDecoration decoration = const InputDecoration(),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign textAlign = TextAlign.start,
  TextAlignVertical? textAlignVertical,
  TextDirection? textDirection,
  bool autofocus = false,
  bool readOnly = false,
  bool obscureText = false,
  String obscuringCharacter = '•',
  bool autocorrect = true,
  bool enableSuggestions = true,
  int? maxLines = 1,
  int? minLines,
  bool expands = false,
  int? maxLength,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onFieldSubmitted,
  FormFieldSetter<String>? onSaved,
  FormFieldValidator<String>? validator,
  bool enabled = true,
  double cursorWidth = 2.0,
  Color? cursorColor,
  EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
  bool? enableInteractiveSelection,
  Iterable<String>? autofillHints,
  AutovalidateMode? autovalidateMode,
  String? restorationId,
  String? forceErrorText,
  FormFieldErrorBuilder? errorBuilder,
  // আরও TextField-related parameters আছে।
})

📌 Note:
   - TextFormField TextField-এর অনেক input parameters inherit/forward করে।
   - Full signature Flutter SDK version অনুযায়ী evolve করে; এখানে মূল Form/input parameters focus করা হয়েছে।

1. initialValue → String?
   - Initial field value।
   - controller দেওয়া থাকলে initialValue দেওয়া যাবে না।

2. controller → TextEditingController?
   - Text input/selection control করে।

3. focusNode → FocusNode?
   - Keyboard focus control করে।

4. decoration → InputDecoration
   - Label, hint, icon, border, helper/error decoration।

5. keyboardType → TextInputType?
   - Keyboard layout hint।

6. textInputAction → TextInputAction?
   - Keyboard action button।

7. maxLines/minLines/expands
   - Single/multiline layout।

8. obscureText → bool
   - Password-style obscuring।

9. maxLength → int?
   - Maximum input length।

10. onChanged → ValueChanged<String>?
    - User input change callback।

11. onFieldSubmitted → ValueChanged<String>?
    - Keyboard submit callback।

12. onSaved → FormFieldSetter<String>?
    - FormState.save() call হলে field value callback।

13. validator → FormFieldValidator<String>?
    - Validation function; null মানে valid।

14. enabled → bool
    - Field enable/disable।

15. autofillHints → Iterable<String>?
    - Platform autofill hints।

16. autovalidateMode → AutovalidateMode?
    - Validation timing।

17. restorationId → String?
    - Restoration state identifier।

18. forceErrorText → String?
    - Externally forced error message।

19. errorBuilder → FormFieldErrorBuilder?
    - Custom error widget builder।

================================================================================
🇧🇩 4.1 FORM – IMPORTANT API
================================================================================

📌 Form constructor:

Form({
  Key? key,
  required Widget child,
  bool canPop = true,
  PopInvokedCallback? onPopInvokedWithResult,
  VoidCallback? onChanged,
  AutovalidateMode? autovalidateMode,
  bool skipDisabled = false,
})

📌 FormState important methods:

1. validate() → bool
   - Descendant FormField-গুলো validate করে।
   - সব valid হলে true।

2. save() → void
   - Descendant field-এর onSaved callbacks চালায়।

3. reset() → void
   - Descendant fields initial state-এ reset করে।

4. validateGranularly() → Set<FormFieldState<dynamic>>
   - Invalid field states ফেরত দেয়।

5. fields → Iterable<FormFieldState<dynamic>>
   - Registered field states।

================================================================================
🇧🇩 4.2 AUTOVALIDATEMODE – ENUM VALUES
================================================================================

1. AutovalidateMode.disabled
   - Automatic validation বন্ধ।

2. AutovalidateMode.always
   - প্রতিটি relevant rebuild/interaction-এ validation।

3. AutovalidateMode.onUserInteraction
   - User interaction শুরু হলে validation।

4. AutovalidateMode.onUnfocus
   - Field focus হারালে validation।

📌 Form-level autovalidateMode field-level setting override/coordinate করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - FormField widgets group করে।

2. FormState
   - validate/save/reset methods দেয়।

3. FormField<String>
   - Generic form field base class।

4. FormFieldState<String>
   - Individual field state।

5. TextField
   - Standalone editable text input।

6. TextEditingController
   - Text/selection controller।

7. InputDecoration
   - Field decoration।

8. FormFieldValidator<String>
   - Validation callback type।

9. FormFieldSetter<String>
   - Save callback type।

10. AutovalidateMode
    - Automatic validation enum।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Required validation

validator: (value) {
  if (value == null || value.trim().isEmpty) {
    return 'This field is required';
  }
  return null;
},

📌 B. Email validation

validator: (value) {
  final email = value?.trim() ?? '';
  if (!email.contains('@')) return 'Invalid email';
  return null;
},

📌 C. Form submit

if (_formKey.currentState!.validate()) {
  _formKey.currentState!.save();
}

📌 D. Reset form

_formKey.currentState!.reset();

📌 E. Autovalidation

TextFormField(
  autovalidateMode: AutovalidateMode.onUserInteraction,
  validator: (value) =>
      value == null || value.isEmpty ? 'Required' : null,
);

📌 F. Force error

TextFormField(
  forceErrorText: serverErrorMessage,
);

📌 G. Multiple fields
   - একই Form-এর মধ্যে email/password/phone fields রাখো।
   - একবার FormState.validate() দিয়ে সব validate করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextFormField
- Form
- FormState
- FormField<String>
- FormFieldState<String>
- FormFieldValidator<String>
- FormFieldSetter<String>
- AutovalidateMode
- TextEditingController
- InputDecoration
- TextField

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and submit an empty email.
2. Enter an invalid email and inspect the error.
3. Enter a valid email and save the form.
4. Add a password TextFormField.
5. Add a phone field with digits-only formatter.
6. Compare AutovalidateMode.disabled and onUserInteraction.
7. Use FormState.validate(), save() and reset().
8. Add forceErrorText for a server-side error.
9. Add multiple fields to one Form.
10. Build a complete registration form with field validation and save handling.

================================================================================
*/
