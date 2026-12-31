import 'package:material_ui/material_ui.dart';

void main() => runApp(const FormFieldPracticeApp());

class FormFieldPracticeApp extends StatelessWidget {
  const FormFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: FormFieldPracticePage(),
    );
  }
}

class FormFieldPracticePage extends StatefulWidget {
  const FormFieldPracticePage({super.key});

  @override
  State<FormFieldPracticePage> createState() => _FormFieldPracticePageState();
}

class _FormFieldPracticePageState extends State<FormFieldPracticePage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FormField Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FormField<bool>(
                initialValue: false,
                validator: (value) {
                  return value == true ? null : 'Accept the terms to continue';
                },
                builder: (field) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: field.value ?? false,
                        onChanged: field.didChange,
                        title: const Text('I accept the terms'),
                        controlAffinity: ListTileControlAffinity.leading,
                      ),
                      if (field.errorText != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            field.errorText!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  final valid = _formKey.currentState?.validate() ?? false;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(valid ? 'Form is valid' : 'Fix the error'),
                    ),
                  );
                },
                child: const Text('Validate'),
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

1. FormField<bool> generic value type bool নির্ধারণ করে।
2. initialValue false দিয়ে initial field value set হয়।
3. builder FormFieldState<bool> পায়।
4. field.value current value access করে।
5. CheckboxListTile.onChanged field.didChange callback-এ bind করা হয়েছে।
6. didChange নতুন value FormField/FormState-কে notify করে।
7. validator invalid হলে error message return করে।
8. field.errorText builder-এ error UI দেখায়।
9. FormState.validate() FormField validator call করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FORMFIELD<T>
================================================================================

📌 FormField<T> কী?
   - Generic form field widget; value ও validation state manage করে।
   - এটি StatefulWidget।
   - Custom input widget-কে Form validation/save/reset lifecycle-এর সঙ্গে যুক্ত করে।
   - TextFormField হলো TextField-এর জন্য specialized FormField<String> wrapper।

📌 Important behavior:
   1. builder required।
   2. initialValue initial state set করে।
   3. validator invalid হলে error String, valid হলে null return করে।
   4. onSaved FormState.save() call হলে current value দেয়।
   5. onReset field reset হলে call হয়।
   6. builder-এর FormFieldState.didChange(value) দিয়ে input value update করতে হয়।
   7. Form ancestor optional; individual field GlobalKey<FormFieldState<T>> দিয়ে manage করা যায়।
   8. Form ancestor থাকলে FormState validate/save/reset সব descendant fields-এ কাজ করে।
   9. forceErrorText external error override করতে পারে।
   10. errorBuilder custom error widget render করতে পারে।

📌 শেখার লক্ষ্য:
   - Custom form input তৈরি করা।
   - FormFieldState ব্যবহার করা।
   - didChange/value/errorText বোঝা।
   - Form ও FormField relationship বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FORMFIELD<T>
================================================================================

📌 Constructor:

FormField<T>({
  Key? key,
  required FormFieldBuilder<T> builder,
  FormFieldSetter<T>? onSaved,
  FormFieldValidator<T>? validator,
  AutovalidateMode? autovalidateMode,
  T? initialValue,
  bool enabled = true,
  FormFieldErrorBuilder? errorBuilder,
  String? forceErrorText,
  String? restorationId,
})

1. builder → FormFieldBuilder<T>
   - Required।
   - FormFieldState<T> নিয়ে field UI build করে।

2. onSaved → FormFieldSetter<T>?
   - FormState.save() হলে current value callback-এ দেয়।

3. validator → FormFieldValidator<T>?
   - Value validate করে; error হলে String, valid হলে null।

4. autovalidateMode → AutovalidateMode?
   - Automatic validation timing।

5. initialValue → T?
   - Initial field value।

6. enabled → bool
   - Default true।
   - false হলে field user input/automatic validation বন্ধ হতে পারে।

7. errorBuilder → FormFieldErrorBuilder?
   - Custom error widget builder।

8. forceErrorText → String?
   - External error message force করে; validator-এর error display override করে।

9. restorationId → String?
   - State restoration identifier।

================================================================================
🇧🇩 4.1 FORMFIELD – IMPORTANT PROPERTIES
================================================================================

1. builder → FormFieldBuilder<T>
2. onSaved → FormFieldSetter<T>?
3. validator → FormFieldValidator<T>?
4. autovalidateMode → AutovalidateMode?
5. initialValue → T?
6. enabled → bool
7. errorBuilder → FormFieldErrorBuilder?
8. forceErrorText → String?
9. restorationId → String?

================================================================================
🇧🇩 4.2 FORMFIELDSTATE<T> – IMPORTANT PROPERTIES
================================================================================

1. value → T?
   - Current field value।

2. errorText → String?
   - Current validation error message।

3. hasError → bool
   - Error আছে কি না।

4. isValid → bool
   - Current value valid কি না; validator check করে কিন্তু errorText/hasError update করে না।

5. hasInteractedByUser → bool
   - User field value modify করেছে কি না।

6. context → BuildContext
   - Field state-এর context।

7. widget → FormField<T>
   - Current FormField configuration।

================================================================================
🇧🇩 4.3 FORMFIELDSTATE<T> – IMPORTANT METHODS
================================================================================

1. didChange(T? value) → void
   - Field value change করে এবং Form-কে notify করে।

2. validate() → bool
   - Validator run করে; valid হলে true।

3. save() → void
   - onSaved callback call করে।

4. reset() → void
   - initialValue-এ reset করে এবং onReset call করে।

5. setValue(T? value) → void
   - Internal field value set করে; framework/internal use-এর জন্য protected API।

6. validateGranularly() নয়
   - Invalid descendant field set FormState.validateGranularly() দেয়।

================================================================================
🇧🇩 4.4 RELATED CALLBACK TYPES
================================================================================

1. FormFieldBuilder<T>
   - Widget Function(FormFieldState<T> field)

2. FormFieldValidator<T>
   - String? Function(T? value)

3. FormFieldSetter<T>
   - void Function(T? newValue)

4. FormFieldErrorBuilder
   - Widget Function(BuildContext context, String errorText)

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - Multiple FormField descendants group করে।

2. FormState
   - Form-level validate/save/reset methods।

3. TextFormField
   - Text input-এর specialized FormField।

4. FormFieldState<T>
   - Individual field state object।

5. AutovalidateMode
   - Validation timing enum।

6. InputDecorator
   - Input decoration UI।

7. InputDecoration
   - Label, hint, border, error/helper text configuration।

8. CheckboxListTile
   - Example-এ custom boolean input widget।

9. GlobalKey<FormFieldState<T>>
   - Individual FormFieldState access।

10. FormFieldValidator<T>
    - Validation callback typedef।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Custom checkbox field

FormField<bool>(
  initialValue: false,
  validator: (value) => value == true ? null : 'Required',
  builder: (field) => Checkbox(
    value: field.value ?? false,
    onChanged: field.didChange,
  ),
);

📌 B. Custom dropdown field

FormField<String>(
  initialValue: null,
  validator: (value) => value == null ? 'Choose an option' : null,
  builder: (field) => DropdownButton<String>(
    value: field.value,
    items: const [
      DropdownMenuItem(value: 'A', child: Text('A')),
      DropdownMenuItem(value: 'B', child: Text('B')),
    ],
    onChanged: field.didChange,
  ),
);

📌 C. External error

FormField<String>(
  forceErrorText: serverError,
  builder: (field) => Text(field.errorText ?? ''),
);

📌 D. Custom error widget

FormField<String>(
  validator: (value) => value == null ? 'Required' : null,
  errorBuilder: (context, errorText) => Text(
    errorText,
    style: const TextStyle(color: Colors.red),
  ),
  builder: (field) => const SizedBox(),
);

📌 E. Individual field key
   - FormField-এ GlobalKey<FormFieldState<T>> দিলে field-level validate/save/reset করা যায়।

📌 F. Lifecycle
   - FormFieldState framework manage করে; manually create/dispose করো না।
   - External controller/focus node থাকলে owner dispose করবে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FormField<T>
- FormFieldState<T>
- Form
- FormState
- TextFormField
- FormFieldBuilder<T>
- FormFieldValidator<T>
- FormFieldSetter<T>
- FormFieldErrorBuilder
- AutovalidateMode
- InputDecorator
- InputDecoration
- GlobalKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and validate without checking the box.
2. Check the box and validate again.
3. Create a custom dropdown FormField.
4. Create a custom date picker FormField.
5. Add onSaved and read the saved value.
6. Add onReset and reset the field.
7. Use forceErrorText for a server error.
8. Create a custom errorBuilder.
9. Use GlobalKey<FormFieldState<bool>> for individual field control.
10. Explain FormFieldState.didChange() versus setState().

================================================================================
*/
