import 'package:material_ui/material_ui.dart';

void main() => runApp(const FormSubmissionPracticeApp());

class FormSubmissionPracticeApp extends StatelessWidget {
  const FormSubmissionPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: FormSubmissionPracticePage(),
    );
  }
}

class FormSubmissionPracticePage extends StatefulWidget {
  const FormSubmissionPracticePage({super.key});

  @override
  State<FormSubmissionPracticePage> createState() =>
      _FormSubmissionPracticePageState();
}

class _FormSubmissionPracticePageState
    extends State<FormSubmissionPracticePage> {
  final _formKey = GlobalKey<FormState>();

  String? _name;
  String? _email;
  bool _isSubmitting = false;

  Future<void> _submit() async {
    if (_isSubmitting) return;

    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    form.save();

    setState(() => _isSubmitting = true);

    try {
      // Replace this delay with a repository/API request.
      await Future<void>.delayed(const Duration(seconds: 1));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Submitted: $_name ($_email)')),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Submission failed: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Submission Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  return value == null || value.trim().isEmpty
                      ? 'Name is required'
                      : null;
                },
                onSaved: (value) => _name = value?.trim(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty) return 'Email is required';
                  if (!email.contains('@')) return 'Enter a valid email';
                  return null;
                },
                onSaved: (value) => _email = value?.trim(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Submit'),
                ),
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

1. GlobalKey<FormState> দিয়ে FormState পাওয়া হয়।
2. Submit-এর আগে FormState.validate() call করা হয়।
3. Valid হলে FormState.save() onSaved callbacks call করে।
4. _isSubmitting true হলে duplicate submit বন্ধ হয়।
5. Async request চলার সময় button disabled ও loading indicator দেখায়।
6. try/catch success/error handling করে।
7. await-এর পরে mounted check করা হয়।
8. finally loading state reset করে।
9. Real app-এ Future.delayed-এর জায়গায় repository/API call বসবে।

================================================================================
🇧🇩 3. LEARNING TOPIC – FORM SUBMISSION HANDLER
================================================================================

📌 Submission Handler কী?
   - Flutter core-এর আলাদা Widget/Class নয়।
   - Form validation, value collection, async operation, loading state ও result handling-এর
     application-level pattern।

📌 Recommended submission flow:
   1. Duplicate submission guard।
   2. FormState.validate()।
   3. FormState.save() বা controller থেকে values collect।
   4. Loading state enable।
   5. Async repository/API request।
   6. Success/error response handle।
   7. Mounted check।
   8. Loading state reset।
   9. প্রয়োজন হলে form reset/navigation।
   10. User-কে accessible feedback দেখানো।

📌 Important:
   1. Validation fail হলে submit request পাঠাবে না।
   2. Async operation চলাকালে submit button disable করো।
   3. await-এর পরে State ব্যবহার করার আগে mounted check করো।
   4. Network error handle করো।
   5. Sensitive values log/snackbar-এ expose করো না।
   6. Form data submit করার আগে normalize/trim করো।
   7. Client validation-এর পাশাপাশি server-side validation দরকার।
   8. Request cancellation/retry policy app architecture অনুযায়ী handle করো।

📌 শেখার লক্ষ্য:
   - Validate-save-submit sequence বোঝা।
   - Async loading/error/success state handle করা।
   - Duplicate submit prevent করা।
   - State lifecycle নিরাপদ রাখা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SUBMISSION FLOW
================================================================================

📌 Submission Handler কোনো Flutter API constructor নয়; নিচের APIs combine করে তৈরি হয়।

1. FormState.validate() → bool
   - সব FormField validate করে।
   - Valid হলে true।

2. FormState.save() → void
   - সব FormField-এর onSaved callback call করে।

3. FormState.reset() → void
   - সব FormField initialValue-এ reset করে।

4. FormField.onSaved → FormFieldSetter<T>?
   - Current field value collect করে।

5. VoidCallback
   - Synchronous button callback type।

6. Future<void>
   - Asynchronous submission method return type।

7. setState(VoidCallback fn) → void
   - Loading/success/error UI state update করে।

8. mounted → bool
   - State এখনও widget tree-তে আছে কি না।

================================================================================
🇧🇩 4.1 SUBMISSION STATE – COMMON FIELDS
================================================================================

1. isSubmitting → bool
   - Request in progress কি না।

2. saved values
   - FormField.onSaved/controller থেকে collected values।

3. submissionError → Object?/String?
   - Request failure information।

4. submissionResult
   - Successful request-এর response/result।

5. retry state
   - Failed request retry করা যাবে কি না।

📌 State values app-specific; Flutter core submission model provide করে না।

================================================================================
🇧🇩 4.2 ASYNC ERROR/SUCCESS HANDLING
================================================================================

1. try
   - Request/operation execute করে।

2. catch
   - Network/validation/server exception handle করে।

3. finally
   - Loading state cleanup করে।

4. mounted
   - Async completion-এর পরে setState/context ব্যবহার নিরাপদ কি না check করে।

5. ScaffoldMessenger
   - SnackBar feedback দেখায়।

6. Navigator
   - Successful submission-এর পরে route change করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - Form fields group করে।

2. FormState
   - validate/save/reset methods।

3. FormField<T>
   - Individual field state।

4. TextFormField
   - Text input with validation।

5. FormFieldSetter<T>
   - Save callback typedef।

6. GlobalKey<FormState>
   - FormState access।

7. Future<T>
   - Async operation result।

8. State.mounted
   - Widget State lifecycle check।

9. ScaffoldMessenger
   - Success/error SnackBar।

10. FilledButton
    - Submit action button।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Validate before submit

final form = formKey.currentState;
if (form == null || !form.validate()) return;
form.save();

📌 B. Prevent duplicate request

if (isSubmitting) return;

📌 C. Loading state

setState(() => isSubmitting = true);

try {
  await repository.submit(data);
} finally {
  if (mounted) {
    setState(() => isSubmitting = false);
  }
}

📌 D. Handle server error

try {
  await repository.submit(data);
} catch (error) {
  if (!mounted) return;
  setState(() => submissionError = error.toString());
}

📌 E. Success feedback
   - SnackBar, dialog, route navigation বা success state দেখাও।
   - Request complete না হওয়া পর্যন্ত success দেখিও না।

📌 F. Architecture
   - Widget থেকে validation/collect।
   - Controller/ViewModel থেকে submit state manage।
   - Repository/API service থেকে network operation।
   - Server response parse করে UI state update।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Form
- FormState
- FormField<T>
- FormFieldState<T>
- TextFormField
- FormFieldSetter<T>
- GlobalKey<FormState>
- Future<T>
- State
- ScaffoldMessenger
- SnackBar
- FilledButton
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and submit empty fields.
2. Add email and password validation.
3. Add duplicate-submit protection.
4. Show a loading indicator during request.
5. Simulate a successful async request.
6. Simulate a failed request and show error feedback.
7. Use mounted after each await before accessing State/context.
8. Reset the form after successful submission.
9. Move submission logic into a repository/service.
10. Explain the difference between validation and submission.

================================================================================
*/
