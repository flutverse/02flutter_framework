import 'package:material_ui/material_ui.dart';

void main() => runApp(const ValidationResultPracticeApp());

class ValidationResultPracticeApp extends StatelessWidget {
  const ValidationResultPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ValidationResultPracticePage(),
    );
  }
}

class ValidationResultPracticePage extends StatefulWidget {
  const ValidationResultPracticePage({super.key});

  @override
  State<ValidationResultPracticePage> createState() =>
      _ValidationResultPracticePageState();
}

class _ValidationResultPracticePageState
    extends State<ValidationResultPracticePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameKey = GlobalKey<FormFieldState<String>>();
  final _emailKey = GlobalKey<FormFieldState<String>>();

  List<String> _validationResults = [];

  void _validateFields() {
    final invalidFields =
        _formKey.currentState?.validateGranularly() ??
        <FormFieldState<Object?>>{};

    setState(() {
      _validationResults = invalidFields
          .map((field) => field.errorText ?? 'Unknown validation error')
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validation Result Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: _nameKey,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  return value == null || value.trim().isEmpty
                      ? 'Name is required'
                      : null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: _emailKey,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty) return 'Email is required';
                  if (!email.contains('@')) return 'Email is invalid';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _validateFields,
                child: const Text('Validate and inspect results'),
              ),
              const SizedBox(height: 16),
              Text(
                'Name valid: ${_nameKey.currentState?.isValid ?? false}',
              ),
              Text(
                'Email error: ${_emailKey.currentState?.errorText ?? 'None'}',
              ),
              if (_validationResults.isNotEmpty) ...[
                const SizedBox(height: 12),
                const Text('Invalid fields:'),
                for (final error in _validationResults)
                  Text('• $error'),
              ],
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

1. GlobalKey<FormState> দিয়ে FormState access করা হয়।
2. প্রতিটি TextFormField-এর GlobalKey<FormFieldState<String>> রাখা হয়েছে।
3. validateGranularly() সব descendant field validate করে।
4. Invalid field states-এর Set return হয়।
5. FormFieldState.errorText error message দেয়।
6. FormFieldState.isValid validation result জানায়।
7. Individual field key দিয়ে field state আলাদাভাবে inspect করা যায়।
8. Invalid result list setState() দিয়ে UI-তে দেখানো হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – VALIDATION RESULT
================================================================================

📌 Validation Result কী?
   - Flutter-এর আলাদা Widget/Class নয়; FormFieldState ও FormState validation methods থেকে
     পাওয়া state/result।
   - FormFieldState individual field-এর value/error/validity ধারণ করে।
   - FormState.validate() overall bool result দেয়।
   - FormState.validateGranularly() invalid fields-এর set দেয়।

📌 Important distinction:
   1. FormState.validate() → bool।
   2. FormState.validateGranularly() → Set<FormFieldState<Object?>>।
   3. FormFieldState.errorText → String?।
   4. FormFieldState.hasError → bool।
   5. FormFieldState.isValid → bool।
   6. FormFieldState.value → current field value।
   7. FormFieldState.hasInteractedByUser → user interaction হয়েছে কি না।
   8. Individual GlobalKey দিয়ে নির্দিষ্ট field state পাওয়া যায়।

📌 Important:
   - isValid getter last validation state reflect করে; এটি নিজে validator trigger করে না।
   - Validation result field rebuild/error presentation-এর সঙ্গে সম্পর্কিত।
   - Invalid fields identify করতে validateGranularly() ব্যবহার করো।
   - Result set-এর iteration order নির্দিষ্ট নয়; order ধরে logic লিখো না।

📌 শেখার লক্ষ্য:
   - FormState validation result বোঝা।
   - Individual FormFieldState inspect করা।
   - Invalid field set থেকে error messages সংগ্রহ করা।
   - Form-level ও field-level result আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FORMSTATE VALIDATION RESULTS
================================================================================

1. validate() → bool
   - সব descendant FormField validate করে।
   - সব valid হলে true; কোনো invalid হলে false।

2. validateGranularly() → Set<FormFieldState<Object?>>
   - সব descendant FormField validate করে।
   - Invalid fields-এর state set return করে।
   - কোনো field invalid না হলে empty Set।

📌 Example:

final invalidFields = formKey.currentState!.validateGranularly();

for (final field in invalidFields) {
  debugPrint(field.errorText);
}

================================================================================
🇧🇩 4.1 FORMFIELDSTATE<T> – RESULT PROPERTIES
================================================================================

1. value → T?
   - Current field value।

2. errorText → String?
   - Current validation error; valid হলে null।

3. hasError → bool
   - Error message আছে কি না।

4. isValid → bool
   - Current value valid কি না; validator check করে, কিন্তু errorText/hasError update করে না।

5. hasInteractedByUser → bool
   - User field-এর value modify করেছে কি না।

6. context → BuildContext
   - Field State-এর context।

7. widget → FormField<T>
   - Current FormField configuration।

================================================================================
🇧🇩 4.2 FORMFIELDSTATE<T> – RESULT/CONTROL METHODS
================================================================================

1. validate() → bool
   - Field validator run করে এবং result/error update করে।

2. didChange(T? value) → void
   - Field value update করে এবং Form-কে notify করে।

3. save() → void
   - onSaved callback call করে।

4. reset() → void
   - Initial value-এ reset করে এবং onReset callback call করে।

5. setValue(T? value) → void
   - Internal value set করে; protected/internal API।

================================================================================
🇧🇩 4.3 GLOBALKEY – INDIVIDUAL FIELD ACCESS
================================================================================

1. GlobalKey<FormFieldState<T>>()
   - Specific FormFieldState identify করে।

2. currentState → FormFieldState<T>?
   - Current field state access করে।

3. currentContext → BuildContext?
   - Field-এর BuildContext access করে।

📌 Example:

final fieldKey = GlobalKey<FormFieldState<String>>();

TextFormField(
  key: fieldKey,
  validator: (value) => value == null || value.isEmpty ? 'Required' : null,
);

// Read result:
final error = fieldKey.currentState?.errorText;
final valid = fieldKey.currentState?.isValid;

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - Form fields group করে।

2. FormState
   - Form-level validation results।

3. FormField<T>
   - Individual form field widget।

4. FormFieldState<T>
   - Value/error/validity state।

5. TextFormField
   - Text input-এর FormField wrapper।

6. GlobalKey
   - Individual field state access।

7. FormFieldValidator<T>
   - Validation callback।

8. AutovalidateMode
   - Automatic validation timing।

9. InputDecoration
   - Error message display।

10. FormFieldErrorBuilder
    - Custom error presentation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Overall bool result

final bool isValid = formKey.currentState!.validate();

📌 B. Invalid fields

final invalid = formKey.currentState!.validateGranularly();

📌 C. Individual error

final error = emailKey.currentState?.errorText;

📌 D. Individual value

final value = emailKey.currentState?.value;

📌 E. Clear errors

formKey.currentState?.clearError();

📌 F. Error count

final count = invalid.length;

📌 G. Result handling
   - Empty invalid set মানে validation pass।
   - Non-empty set মানে invalid fields আছে।
   - Set iteration order-এর উপর নির্ভর করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Form
- FormState
- FormField<T>
- FormFieldState<T>
- TextFormField
- GlobalKey
- FormFieldValidator<T>
- AutovalidateMode
- InputDecoration
- FormFieldErrorBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and validate with empty fields.
2. Inspect FormState.validate() boolean result.
3. Inspect validateGranularly() invalid field set.
4. Read each field's errorText.
5. Read each field's isValid property.
6. Use GlobalKey to inspect one field.
7. Display an invalid field count.
8. Clear errors without resetting values.
9. Test a form where every field is valid.
10. Explain the difference between validate() and validateGranularly().

================================================================================
*/
