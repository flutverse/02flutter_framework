import 'package:material_ui/material_ui.dart';

void main() => runApp(const ValidationPracticeApp());

class ValidationPracticeApp extends StatelessWidget {
  const ValidationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ValidationPracticePage(),
    );
  }
}

class ValidationPracticePage extends StatefulWidget {
  const ValidationPracticePage({super.key});

  @override
  State<ValidationPracticePage> createState() => _ValidationPracticePageState();
}

class _ValidationPracticePageState extends State<ValidationPracticePage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';

    if (email.isEmpty) return 'Email is required';
    if (!email.contains('@')) return 'Enter a valid email';

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.length < 8) {
      return 'Password must contain at least 8 characters';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value != _passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;

    if (!valid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All fields are valid')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validation Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: _validateEmail,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                validator: _validatePassword,
              ),
              const SizedBox(height: 12),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm password',
                  border: OutlineInputBorder(),
                ),
                validator: _validateConfirmPassword,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submit,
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

1. FormKey দিয়ে FormState access করা হয়।
2. Email/password-এর জন্য আলাদা validator function তৈরি করা হয়েছে।
3. Validator valid হলে null, invalid হলে error String return করে।
4. Confirm password validator অন্য controller-এর value compare করে।
5. AutovalidateMode.onUserInteraction input interaction-এর পরে validation চালায়।
6. FormState.validate() সব descendant FormField validate করে।
7. Invalid field-এর error message TextFormField decoration-এ দেখায়।
8. Controller dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – VALIDATION LAYER
================================================================================

📌 Validation কী?
   - User input নির্দিষ্ট business/data rules পূরণ করছে কি না তা পরীক্ষা করা।
   - Flutter FormField.validator callback দিয়ে synchronous validation করে।
   - FormState.validate() একাধিক field একসঙ্গে validate করে।

📌 Validation flow:
   1. User input দেয়।
   2. AutovalidateMode অথবা FormState.validate() validator trigger করে।
   3. Validator current value পায়।
   4. Valid হলে null return করে।
   5. Invalid হলে error message return করে।
   6. FormFieldState errorText update করে।
   7. InputDecoration errorText/error widget display করে।

📌 Important:
   1. FormFieldValidator<T> returns String?।
   2. null মানে valid; non-null String মানে invalid।
   3. Validator synchronous ও দ্রুত হওয়া উচিত।
   4. Validator-এর ভিতরে network request করো না।
   5. Cross-field validation অন্য controller/field state compare করতে পারে।
   6. Server-side validation client validation-এর বিকল্প নয়।
   7. Async server error forceErrorText বা separate state দিয়ে show করো।
   8. AutovalidateMode validation timing control করে।
   9. validateGranularly() invalid fields identify করতে পারে।
   10. Error message concise ও accessible হওয়া উচিত।

📌 শেখার লক্ষ্য:
   - Required/email/length validation করা।
   - Cross-field validation করা।
   - AutovalidateMode ব্যবহার করা।
   - FormState validation results handle করা।
   - Async/server validation আলাদা manage করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FORMFIELDVALIDATOR<T>
================================================================================

typedef FormFieldValidator<T> = String? Function(T? value);

1. value → T?
   - Current field value।

2. return String?
   - null: valid।
   - String: validation error message।

📌 Common validator patterns:

1. Required:
   - value == null || value.trim().isEmpty

2. Minimum length:
   - value == null || value.length < minimum

3. Email:
   - Basic format checks; production-grade validation rule carefully define করো।

4. Numeric range:
   - Parse number; min/max range verify করো।

5. Cross-field:
   - Current value অন্য field/controller value-এর সঙ্গে compare করো।

================================================================================
🇧🇩 4.1 FORMFIELD – VALIDATION PROPERTIES
================================================================================

1. validator → FormFieldValidator<T>?
   - Validation callback।

2. forceErrorText → String?
   - External error force করে; validator-generated error display override করে।

3. autovalidateMode → AutovalidateMode?
   - Automatic validation timing।

4. enabled → bool
   - Disabled field validation behavior control করে।

5. errorBuilder → FormFieldErrorBuilder?
   - Custom error widget build করে।

6. initialValue → T?
   - Initial value।

7. onSaved → FormFieldSetter<T>?
   - Form save callback।

================================================================================
🇧🇩 4.2 AUTOVALIDATEMODE – ENUM
================================================================================

1. AutovalidateMode.disabled
   - Automatic validation বন্ধ।

2. AutovalidateMode.always
   - Always validate।

3. AutovalidateMode.onUserInteraction
   - User interaction-এর পরে validate।

4. AutovalidateMode.onUnfocus
   - Field focus হারালে validate।

5. AutovalidateMode.onUserInteractionIfError
   - User interaction ও existing error থাকলে validate।

================================================================================
🇧🇩 4.3 FORMSTATE – VALIDATION METHODS
================================================================================

1. validate() → bool
   - সব descendant FormField validate করে।
   - কোনো error না থাকলে true।

2. validateGranularly() → Set<FormFieldState<Object?>>
   - Invalid field states return করে।

3. clearError() → void
   - Field values reset না করে error messages clear করে।

4. save() → void
   - Validated/current values onSaved callback-এ পাঠায়।

5. reset() → void
   - Field values initialValue-এ reset করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - Form fields group করে।

2. FormState
   - Form-level validation methods।

3. FormField<T>
   - Generic field with validation state।

4. FormFieldState<T>
   - Current value/error state।

5. TextFormField
   - Text input validation wrapper।

6. FormFieldValidator<T>
   - Validation callback typedef।

7. FormFieldSetter<T>
   - Save callback typedef।

8. AutovalidateMode
   - Validation timing enum।

9. InputDecoration
   - Error/helper text display।

10. TextEditingController
    - Cross-field input values read করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Required validator

String? requiredValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'This field is required';
  }
  return null;
}

📌 B. Minimum length

String? minLengthValidator(String? value, int minimum) {
  if (value == null || value.length < minimum) {
    return 'Minimum $minimum characters required';
  }
  return null;
}

📌 C. Numeric range

String? ageValidator(String? value) {
  final age = int.tryParse(value ?? '');
  if (age == null) return 'Enter a valid number';
  if (age < 18 || age > 100) return 'Age must be between 18 and 100';
  return null;
}

📌 D. Cross-field validation

String? confirmPasswordValidator(String? value, String password) {
  return value == password ? null : 'Passwords do not match';
}

📌 E. External/server error

TextFormField(
  forceErrorText: serverErrorMessage,
);

📌 F. Async validation
   - Network call validator-এর ভিতরে নয়।
   - Submit/field-change event-এ async request করো।
   - Loading/error state parent-এ রাখো।
   - Server error forceErrorText বা helper UI দিয়ে display করো।

📌 G. Validation and security
   - Client validation UX improve করে; security enforcement server/backend-এও করতে হবে।
   - Email regex alone সব valid email নিশ্চিত করে না।
   - Error messages sensitive account existence leak করবে কি না বিবেচনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FormFieldValidator<T>
- FormField<T>
- FormFieldState<T>
- Form
- FormState
- TextFormField
- AutovalidateMode
- InputDecoration
- TextEditingController
- FormFieldSetter<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example with empty values.
2. Add required validation for every field.
3. Add email format validation.
4. Add password minimum length validation.
5. Add confirm-password cross-field validation.
6. Change AutovalidateMode.
7. Use validateGranularly() to find invalid fields.
8. Display a simulated server error with forceErrorText.
9. Implement async username availability outside validator.
10. Explain why client validation cannot replace server validation.

================================================================================
*/
