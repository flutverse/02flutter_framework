import 'package:material_ui/material_ui.dart';

void main() => runApp(const FormPracticeApp());

class FormPracticeApp extends StatelessWidget {
  const FormPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: FormPracticePage(),
    );
  }
}

class FormPracticePage extends StatefulWidget {
  const FormPracticePage({super.key});

  @override
  State<FormPracticePage> createState() => _FormPracticePageState();
}

class _FormPracticePageState extends State<FormPracticePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  String? _savedName;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState;

    if (form == null || !form.validate()) return;

    form.save();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved: $_savedName')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Name is required';
                  }
                  return null;
                },
                onSaved: (value) => _savedName = value?.trim(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: _submit,
                      child: const Text('Validate and Save'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () => _formKey.currentState?.reset(),
                    child: const Text('Reset'),
                  ),
                ],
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

1. Form একাধিক FormField descendant-এর state group করে।
2. GlobalKey<FormState> দিয়ে FormState access করা হয়।
3. TextFormField FormField<String> হিসেবে Form-এর সঙ্গে register হয়।
4. FormState.validate() সব registered fields validate করে।
5. validator invalid হলে error String, valid হলে null return করে।
6. FormState.save() প্রতিটি field-এর onSaved callback call করে।
7. FormState.reset() সব field initialValue-তে reset করে।
8. autovalidateMode.onUserInteraction user interaction-এর পরে validation চালায়।
9. onChanged যেকোনো descendant FormField value change হলে call হয়।
10. Plain TextField Form-এর সঙ্গে register হয় না; Form validation-এর জন্য FormField/TextFormField লাগবে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FORM
================================================================================

📌 Form কী?
   - Related form fields group করার container widget।
   - এটি StatefulWidget।
   - Descendant FormField state register করে।
   - FormState দিয়ে validate, save, reset ও clear error করা যায়।

📌 Important behavior:
   1. Form child required।
   2. Form-এর মধ্যে TextFormField/ FormField ব্যবহার করো।
   3. Plain TextField FormState validation/save lifecycle-এ অংশ নেয় না।
   4. GlobalKey<FormState> দিয়ে FormState access করা যায়।
   5. Form.of(context) nearest FormState দেয়।
   6. Form.maybeOf(context) Form না থাকলে null দেয়।
   7. autovalidateMode validation timing control করে।
   8. onChanged descendant field value change হলে call হয়।
   9. canPop false হলে current route pop block হয়।
   10. onPopInvokedWithResult route pop result notification দেয়; pop prevent করার জন্য canPop ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Form ও FormField-এর relationship বোঝা।
   - FormState validate/save/reset methods ব্যবহার করা।
   - AutovalidateMode configure করা।
   - Route pop guard ও form lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FORM
================================================================================

📌 Constructor:

Form({
  Key? key,
  required Widget child,
  bool? canPop,
  PopInvokedWithResultCallback<Object?>? onPopInvokedWithResult,
  VoidCallback? onChanged,
  AutovalidateMode? autovalidateMode,
  @Deprecated('Use onPopInvokedWithResult instead.')
  PopInvokedCallback? onPopInvoked,
  @Deprecated('Use canPop and/or onPopInvokedWithResult instead.')
  WillPopCallback? onWillPop,
})

1. key → Key?
   - FormState access/reuse-এর জন্য GlobalKey ব্যবহার হয়।

2. child → Widget
   - Required।
   - FormField descendants-এর subtree।

3. canPop → bool?
   - Default null; effective true।
   - false হলে route pop block করে।

4. onPopInvokedWithResult → PopInvokedWithResultCallback<Object?>?
   - Route pop attempt handled হওয়ার পরে callback।
   - didPop ও result দেয়; pop prevent করে না।

5. onChanged → VoidCallback?
   - যেকোনো descendant FormField change হলে call হয়।

6. autovalidateMode → AutovalidateMode?
   - Default AutovalidateMode.disabled।
   - Form fields কখন auto validate হবে।

7. onPopInvoked → PopInvokedCallback?
   - Deprecated after Flutter 3.22; onPopInvokedWithResult ব্যবহার করো।

8. onWillPop → WillPopCallback?
   - Deprecated; canPop/onPopInvokedWithResult ব্যবহার করো।

================================================================================
🇧🇩 4.1 FORM – STATIC METHODS
================================================================================

1. Form.of(BuildContext context) → FormState
   - Nearest Form ancestor-এর FormState return করে।
   - Form না থাকলে assertion/exception।

2. Form.maybeOf(BuildContext context) → FormState?
   - Nearest FormState return করে; না থাকলে null।

📌 Example:

final formState = Form.maybeOf(context);
formState?.validate();

================================================================================
🇧🇩 4.2 FORMSTATE – IMPORTANT PROPERTIES
================================================================================

1. fields → Iterable<FormFieldState>
   - বর্তমানে Form-এর সঙ্গে registered FormField states।

2. context → BuildContext
   - FormState-এর location।

3. mounted → bool
   - State widget tree-তে mounted কি না।

4. widget → Form
   - Current Form configuration।

================================================================================
🇧🇩 4.3 FORMSTATE – IMPORTANT METHODS
================================================================================

1. validate() → bool
   - সব descendant FormField validate করে।
   - কোনো error না থাকলে true।

2. validateGranularly() → Set<FormFieldState<Object?>>
   - Invalid field states-এর set return করে।

3. save() → void
   - সব descendant field-এর onSaved callback call করে।

4. reset() → void
   - সব descendant field initialValue-তে reset করে।
   - Form.onChanged callback trigger হতে পারে।

5. clearError() → void
   - Field values reset না করে validation errors clear করে।

📌 FormState.saveAndValidate() Flutter core API নয়; validate() ও save() আলাদাভাবে call করো।

================================================================================
🇧🇩 4.4 AUTOVALIDATEMODE – ENUM
================================================================================

1. AutovalidateMode.disabled
   - Automatic validation বন্ধ; default।

2. AutovalidateMode.always
   - Always validate।

3. AutovalidateMode.onUserInteraction
   - User interaction-এর পরে validate।

4. AutovalidateMode.onUnfocus
   - Field focus হারালে validate।

5. AutovalidateMode.onUserInteractionIfError
   - User interaction ও existing error থাকলে validate।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. FormField<T>
   - Individual form field widget।

2. FormFieldState<T>
   - Individual field state।

3. TextFormField
   - TextField-এর FormField wrapper।

4. FormState
   - Form-level validation/save/reset state।

5. GlobalKey<FormState>
   - FormState direct access।

6. AutovalidateMode
   - Automatic validation timing।

7. FormFieldValidator<T>
   - Validator callback typedef।

8. FormFieldSetter<T>
   - Save callback typedef।

9. PopScope
   - Route pop handling।

10. InputDecoration
    - TextFormField decoration।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Validate and save

final form = formKey.currentState;

if (form != null && form.validate()) {
  form.save();
}

📌 B. Reset

formKey.currentState?.reset();

📌 C. Find FormState from context

final form = Form.maybeOf(context);
form?.validate();

📌 D. Find invalid fields

final invalidFields = formKey.currentState?.validateGranularly();

📌 E. Clear errors without resetting values

formKey.currentState?.clearError();

📌 F. Route pop protection

Form(
  canPop: false,
  onPopInvokedWithResult: (didPop, result) {
    // Handle attempted route pop.
  },
  child: const MyFormContent(),
);

📌 G. FormField requirement
   - TextField plain widget; Form-এর validation lifecycle-এ register হয় না।
   - TextFormField/FormField ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Form
- FormState
- FormField<T>
- FormFieldState<T>
- TextFormField
- GlobalKey<FormState>
- AutovalidateMode
- FormFieldValidator<T>
- FormFieldSetter<T>
- PopScope
- InputDecoration

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and submit an empty name.
2. Add a second TextFormField.
3. Validate all fields with FormState.validate().
4. Save values with FormState.save().
5. Reset all fields with FormState.reset().
6. Change AutovalidateMode values.
7. Use Form.of(context) and Form.maybeOf(context).
8. Find invalid fields with validateGranularly().
9. Clear errors without resetting values.
10. Explain why plain TextField does not participate in Form validation.

================================================================================
*/
