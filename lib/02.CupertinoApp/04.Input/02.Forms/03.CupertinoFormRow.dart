// File: 03.CupertinoFormRow.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const FormRowApp());

class FormRowApp extends StatelessWidget {
  const FormRowApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: FormRowPage(),
      );
}

class FormRowPage extends StatelessWidget {
  const FormRowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('CupertinoFormRow'),
      ),
      child: SafeArea(
        child: ListView(
          children: [
            CupertinoFormSection(
              header: const Text('SECURITY'),
              children: const [
                CupertinoFormRow(
                  prefix: Text('Password'),
                  helper: Text('Use at least 8 characters.'),
                  child: Text('••••••••'),
                ),
                CupertinoFormRow(
                  prefix: Text('Recovery email'),
                  helper: Text('Used to recover your account.'),
                  child: Text('rafi@example.com'),
                ),
                CupertinoFormRow(
                  prefix: Text('Verification'),
                  error: Text('Verification is required.'),
                  child: Text('Pending'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoFormRow ব্যবহার করে label, value, helper এবং error message-সহ form
row দেখানো হয়েছে। Row-গুলো CupertinoFormSection-এর children হিসেবে রয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. prefix বাম পাশে label দেখায়।
2. child হলো row-এর মূল content এবং এটি required।
3. helper child-এর সঙ্গে সহায়ক তথ্য দেখায়।
4. error validation বা error state-এর তথ্য দেখায়।
5. padding row-এর internal spacing নির্ধারণ করে।
6. CupertinoFormSection একাধিক row-কে group করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOFORMROW
================================================================================
CupertinoFormRow iOS-style form-এর একটি horizontal row। সাধারণত prefix-এ
field label এবং child-এ input বা value রাখা হয়। helper ও error দিয়ে অতিরিক্ত
নির্দেশনা এবং validation feedback দেখানো যায়। এটি নিজে FormField নয়; validation
logic parent form বা child input-এর মাধ্যমে পরিচালিত হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- prefix: Widget?; row-এর leading label/content।
- child: Widget; row-এর মূল content, required।
- helper: Widget?; সহায়ক content।
- error: Widget?; error content।
- padding: EdgeInsetsGeometry?; row-এর padding।
- isError: bool?; error appearance নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoFormSection: form row-গুলো group করে।
- CupertinoTextFormFieldRow: form row-এর মধ্যে text input ও validation।
- CupertinoTextField: সাধারণ Cupertino input।
- Form: একাধিক FormField-এর validation পরিচালনা করে।
- FormField: field-এর value ও validation state পরিচালনা করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- prefix-এ Icon ও Text একসঙ্গে ব্যবহার করুন।
- helper এবং error-এর visual difference পর্যবেক্ষণ করুন।
- isError true/false করে appearance পরীক্ষা করুন।
- child হিসেবে CupertinoSwitch বা CupertinoTextField ব্যবহার করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoFormRow
- CupertinoFormSection
- CupertinoTextFormFieldRow
- Form
- FormField
- CupertinoTextField
- CupertinoSwitch

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Profile form-এর জন্য Name row তৈরি করুন।
2. helper text যোগ করুন।
3. error message পরিবর্তন করুন।
4. isError true করে UI পরীক্ষা করুন।
================================================================================
*/