import 'dart:convert';

import 'package:material_ui/material_ui.dart';

class RegistrationData {
  const RegistrationData({
    required this.firstName,
    required this.age,
    required this.email,
  });

  final String firstName;
  final int age;
  final String email;

  Map<String, Object> toJson() {
    return {
      'firstName': firstName,
      'age': age,
      'email': email,
    };
  }

  String toJsonString() => jsonEncode(toJson());
}

void main() => runApp(const StructuredDataPracticeApp());

class StructuredDataPracticeApp extends StatelessWidget {
  const StructuredDataPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: StructuredDataPracticePage(),
    );
  }
}

class StructuredDataPracticePage extends StatefulWidget {
  const StructuredDataPracticePage({super.key});

  @override
  State<StructuredDataPracticePage> createState() =>
      _StructuredDataPracticePageState();
}

class _StructuredDataPracticePageState
    extends State<StructuredDataPracticePage> {
  final _formKey = GlobalKey<FormState>();

  String _firstName = '';
  String _ageText = '';
  String _email = '';

  RegistrationData? _result;

  void _createStructuredData() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;

    form.save();

    final data = RegistrationData(
      firstName: _firstName,
      age: int.parse(_ageText),
      email: _email,
    );

    setState(() => _result = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Structured Form Data')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'First name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    return value == null || value.trim().isEmpty
                        ? 'First name is required'
                        : null;
                  },
                  onSaved: (value) => _firstName = value!.trim(),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Age',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final age = int.tryParse(value ?? '');
                    if (age == null) return 'Enter a valid age';
                    if (age < 1 || age > 120) return 'Age must be 1–120';
                    return null;
                  },
                  onSaved: (value) => _ageText = value!.trim(),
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
                  onSaved: (value) => _email = value!.trim(),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _createStructuredData,
                  child: const Text('Create data object'),
                ),
              ],
            ),
          ),
          if (_result != null) ...[
            const SizedBox(height: 24),
            const Text(
              'Structured model',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(_result!.toJsonString()),
          ],
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. RegistrationData immutable model class individual form values group করে।
2. Form-এর TextFormField widgets raw text input নেয়।
3. validator প্রতিটি value validate করে।
4. onSaved callback values parent State-এ collect করে।
5. FormState.validate() fail হলে model তৈরি হয় না।
6. FormState.save() success হলে onSaved callbacks execute হয়।
7. int.parse() age string-কে integer-এ convert করে; validator আগে parseability নিশ্চিত করে।
8. RegistrationData.toJson() typed Map তৈরি করে।
9. jsonEncode() Map-কে JSON string-এ convert করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – STRUCTURED FORM DATA
================================================================================

📌 Structured Data কী?
   - Related form values-কে named fields-সহ model object বা Map-এ organize করা।
   - Flutter-এর আলাদা Widget/Class নয়; এটি application data modeling concept।

📌 Data flow:
   1. TextFormField user input নেয়।
   2. FormField.validator input check করে।
   3. FormState.validate() all fields validate করে।
   4. FormState.save() onSaved callbacks run করে।
   5. Values typed model object-এ assign হয়।
   6. Model toJson() Map তৈরি করে।
   7. jsonEncode() JSON string তৈরি করে।
   8. Repository/API layer model serialize করে data send করতে পারে।

📌 Important:
   1. UI input value সাধারণত String হিসেবে আসে।
   2. Numeric/date/boolean fields প্রয়োজন অনুযায়ী parse/convert করো।
   3. Model class named fields দেয়; positional list-এর তুলনায় readable।
   4. Model immutable রাখলে accidental mutation কমে।
   5. Validation ও data parsing আলাদা responsibility।
   6. Invalid input parse করার আগে validate করো।
   7. JSON serialization API/storage contract অনুযায়ী করো।
   8. Sensitive data JSON/log output-এ expose করো না।
   9. Nested data-এর জন্য nested model class ব্যবহার করা যায়।
   10. Backend schema ও client model field names consistent রাখো।

📌 শেখার লক্ষ্য:
   - Form values model object-এ collect করা।
   - String থেকে typed value parse করা।
   - toJson() ও jsonEncode() ব্যবহার করা।
   - UI/form ও data model আলাদা রাখা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – REGISTRATIONDATA MODEL
================================================================================

📌 Model constructor:

RegistrationData({
  required String firstName,
  required int age,
  required String email,
})

1. firstName → String
   - User first name।

2. age → int
   - Parsed numeric age।

3. email → String
   - Normalized email address।

📌 Properties:
1. firstName → String
2. age → int
3. email → String

📌 Model methods:

1. toJson() → Map<String, Object>
   - Model fields named key/value pairs-এ convert করে।

2. toJsonString() → String
   - toJson() result jsonEncode() দিয়ে JSON string করে।

================================================================================
🇧🇩 4.1 FORM-TO-MODEL – IMPORTANT FLUTTER API
================================================================================

1. FormState.validate() → bool
   - Model creation-এর আগে validation করে।

2. FormState.save() → void
   - FormField.onSaved callbacks execute করে।

3. FormFieldSetter<T>
   - void Function(T? newValue)
   - Form value model field-এ collect করতে ব্যবহার হয়।

4. TextFormField.onSaved
   - Current text value callback-এ দেয়।

5. TextFormField.validator
   - Model conversion-এর আগে input validate করে।

6. GlobalKey<FormState>
   - FormState access করে।

================================================================================
🇧🇩 4.2 JSON SERIALIZATION – DART API
================================================================================

1. jsonEncode(Object? object) → String
   - Dart Map/List/value JSON string-এ encode করে।

2. jsonDecode(String source) → dynamic
   - JSON string Dart Map/List/value-এ decode করে।

3. Map<String, Object?>
   - Nullable mixed values-এর typed key/value structure।

4. Map<String, Object>
   - Non-null mixed values-এর typed key/value structure।

📌 JSON encode করার আগে model field types ও nullability API contract অনুযায়ী নির্ধারণ করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Form
   - Form fields group করে।

2. FormState
   - Validate/save/reset methods।

3. FormField<T>
   - Individual field state।

4. TextFormField
   - Text input with validation/save callbacks।

5. FormFieldSetter<T>
   - Save callback typedef।

6. RegistrationData
   - Example immutable data model।

7. Map<K, V>
   - Key/value structured data।

8. jsonEncode/jsonDecode
   - JSON serialization/deserialization।

9. int.tryParse()
   - Safe numeric parsing।

10. Repository/API service
    - Model data persist/send করে; app architecture-এর অংশ।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Model to Map

final Map<String, Object> json = data.toJson();

📌 B. Map to JSON string

final String jsonText = jsonEncode(json);

📌 C. JSON string to Map

final decoded = jsonDecode(jsonText) as Map<String, dynamic>;

📌 D. Numeric parsing

final age = int.tryParse(ageText);

📌 E. Nullable field
   - Optional model field-এর জন্য String? / int? ব্যবহার করো।
   - JSON map-এ null include হবে কি না API contract অনুযায়ী ঠিক করো।

📌 F. Nested model
   - Address/department-এর মতো related fields separate class-এ রাখো।
   - Parent model-এর toJson() nested model.toJson() call করতে পারে।

📌 G. Data normalization
   - Text trim/lowercase/canonicalize করার নিয়ম domain অনুযায়ী ঠিক করো।
   - Email comparison-এর আগে server/backend policy follow করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND APIs
================================================================================

- RegistrationData
- Form
- FormState
- FormField<T>
- TextFormField
- FormFieldSetter<T>
- GlobalKey<FormState>
- Map<K, V>
- jsonEncode
- jsonDecode
- int.tryParse

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and enter valid data.
2. Add phone number to RegistrationData.
3. Add optional address field.
4. Convert age from String to int safely.
5. Add a nested Address model.
6. Implement RegistrationData.fromJson().
7. Encode the model using jsonEncode().
8. Decode JSON back into a model.
9. Add model equality/hashCode.
10. Explain why form input values should be converted into a typed model before API submission.

================================================================================
*/
