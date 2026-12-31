// File: 04.CupertinoTextFormFieldRow.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const TextFormRowApp());

class TextFormRowApp extends StatelessWidget {
  const TextFormRowApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: TextFormRowPage(),
      );
}

class TextFormRowPage extends StatefulWidget {
  const TextFormRowPage({super.key});

  @override
  State<TextFormRowPage> createState() => _TextFormRowPageState();
}

class _TextFormRowPageState extends State<TextFormRowPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      showCupertinoDialog<void>(
        context: context,
        builder: (dialogContext) => CupertinoAlertDialog(
          title: const Text('Form submitted'),
          content: Text('Name: ${_nameController.text.trim()}'),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Text Form Field Row'),
      ),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            children: [
              CupertinoFormSection(
                header: const Text('PERSONAL DETAILS'),
                children: [
                  CupertinoTextFormFieldRow(
                    prefix: const Text('Name'),
                    controller: _nameController,
                    placeholder: 'Enter your name',
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Name is required';
                      }
                      if (value.trim().length < 2) {
                        return 'Enter at least 2 characters';
                      }
                      return null;
                    },
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: CupertinoButton.filled(
                  onPressed: _submit,
                  child: const Text('Submit'),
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
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTextFormFieldRow দিয়ে Form-এর মধ্যে name input তৈরি করা হয়েছে।
Submit button চাপলে validator চলে এবং valid হলে dialog-এ নাম দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. GlobalKey<FormState> দিয়ে Form state access করা হয়েছে।
2. TextEditingController field-এর text ধরে রাখে।
3. CupertinoTextFormFieldRow prefix label ও input এক row-তে সাজায়।
4. validator invalid input-এর জন্য error string ফেরত দেয়।
5. FormState.validate() সব field validate করে।
6. controller initState-এ তৈরি এবং dispose-এ release করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTEXTFORMFIELDROW
================================================================================
CupertinoTextFormFieldRow হলো Cupertino form-এর জন্য TextFormField-ধরনের
widget। এটি CupertinoFormRow-এর layout-এ text input যুক্ত করে এবং FormField
validation, save ও change handling সমর্থন করে। Form-এর descendant হিসেবে
ব্যবহার করলে FormState.validate() দিয়ে validation চালানো যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- prefix: Widget?; row-এর label।
- controller: TextEditingController?; input text নিয়ন্ত্রণ করে।
- initialValue: String?; controller না থাকলে প্রাথমিক value।
- placeholder: String?; empty input hint।
- validator: FormFieldValidator<String>?; validation function।
- onSaved: FormFieldSetter<String>?; form save callback।
- onChanged: ValueChanged<String>?; text change callback।
- onFieldSubmitted: ValueChanged<String>?; submit callback।
- keyboardType: TextInputType?; keyboard type।
- textInputAction: TextInputAction?; keyboard action।
- textCapitalization: TextCapitalization; capitalization।
- obscureText: bool; input hide করে।
- maxLength: int?; maximum character count।
- enabled: bool; input সক্রিয় কি না।
- readOnly: bool; edit বন্ধ রাখে।
- style: TextStyle?; input text style।
- padding: EdgeInsetsGeometry?; row padding।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Form: form fields group করে।
- FormState.validate(): সব field validate করে।
- FormState.save(): field-এর onSaved callback চালায়।
- FormFieldValidator<String>: validation callback type।
- TextEditingController: text ও selection নিয়ন্ত্রণ করে।
- CupertinoFormSection: row-গুলো group করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- email field-এর জন্য TextInputType.emailAddress ব্যবহার করুন।
- password field-এর জন্য obscureText true করুন।
- onSaved callback দিয়ে form data সংগ্রহ করুন।
- একাধিক CupertinoTextFormFieldRow যোগ করে validation পরীক্ষা করুন।
- controller ব্যবহার না করে initialValue দিয়ে পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTextFormFieldRow
- CupertinoFormRow
- CupertinoFormSection
- Form
- FormState
- FormField
- TextEditingController
- GlobalKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Email field যোগ করে email validation লিখুন।
2. Name field-এর minimum length 3 করুন।
3. FormState.save() দিয়ে data সংগ্রহ করুন।
4. Password field যোগ করে obscureText ব্যবহার করুন।
================================================================================
*/