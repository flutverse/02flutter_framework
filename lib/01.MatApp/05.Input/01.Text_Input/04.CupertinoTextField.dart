// File: 04.CupertinoTextField.dart
import 'package:flutter/cupertino.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const CupertinoTextFieldApp());
}

class CupertinoTextFieldApp extends StatelessWidget {
  const CupertinoTextFieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('CupertinoTextField Practice'),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: CupertinoTextField(
                placeholder: 'iOS style input',
                padding: const EdgeInsets.all(16),
                keyboardType: TextInputType.text,
                clearButtonMode: OverlayVisibilityMode.editing,
                maxLines: 1,
                onChanged: (value) {},
                onSubmitted: (value) {},
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTextField)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   CupertinoApp ➔ CupertinoPageScaffold ➔ SafeArea ➔ Center ➔ Padding ➔ [ 🎯 CupertinoTextField ]

📌 CupertinoTextField-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - iOS (Cupertino) স্টাইলে টেক্সট ইনপুট দেখানো।
   - placeholder, padding, clear button, keyboard type ইত্যাদি নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - controller: TextEditingController দিয়ে টেক্সট নিয়ন্ত্রণ।
   - placeholder: ইনপুট খালি থাকলে দেখানো হিন্ট টেক্সট।
   - padding: ইনপুট ফিল্ডের অভ্যন্তরীণ প্যাডিং।
   - keyboardType: কীবোর্ডের ধরন।
   - clearButtonMode: clear button কখন দেখাবে তা নিয়ন্ত্রণ।
   - maxLines: সর্বোচ্চ লাইন সংখ্যা।
   - onChanged: ইনপুট পরিবর্তনে callback।
   - onSubmitted: সাবমিটে callback।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - iOS native look
   - Clear button
   - Placeholder
   - Keyboard type control

4. Child Relationship:
   - CupertinoTextField একটি Leaf Widget (child নেই)।

5. State Management:
   - controller ব্যবহার করে state নিয়ন্ত্রণ করা যায়।
*/

/*
================================================================================
🇧🇩 3. CUPERTINO TEXT FIELD – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
*/

/*
CupertinoTextField(
  // controller
  controller: null,

  // focusNode
  focusNode: null,

  // decoration (BoxDecoration?)
  decoration: null,

  // padding
  // EdgeInsetsGeometry?
  // Default: EdgeInsets.all(6.0)? (depends)
  padding: const EdgeInsets.all(6.0),

  // placeholder
  placeholder: null,

  // placeholderStyle
  placeholderStyle: null,

  // prefix / suffix
  prefix: null,
  suffix: null,
  prefixMode: OverlayVisibilityMode.always,
  suffixMode: OverlayVisibilityMode.always,

  // clearButtonMode
  // OverlayVisibilityMode
  // Values: never, editing, notEditing, always
  clearButtonMode: OverlayVisibilityMode.never,

  // readOnly
  readOnly: false,

  // obscureText
  obscureText: false,

  // obscuringCharacter
  obscuringCharacter: '•',

  // enabled
  enabled: true,

  // autocorrect
  autocorrect: true,

  // enableSuggestions
  enableSuggestions: true,

  // maxLines
  // int?
  // Default: 1
  maxLines: 1,

  // minLines
  minLines: null,

  // maxLength
  maxLength: null,

  // maxLengthEnforcement
  maxLengthEnforcement: null,

  // onChanged
  onChanged: null,

  // onEditingComplete
  onEditingComplete: null,

  // onSubmitted
  onSubmitted: null,

  // inputFormatters
  inputFormatters: null,

  // keyboardType
  // TextInputType
  // Default: TextInputType.text
  keyboardType: TextInputType.text,

  // textInputAction
  textInputAction: null,

  // textCapitalization
  textCapitalization: TextCapitalization.none,

  // style
  // TextStyle?
  style: null,

  // textAlign
  textAlign: TextAlign.start,

  // textAlignVertical
  textAlignVertical: null,

  // textDirection
  textDirection: null,

  // autofocus
  autofocus: false,

  // showCursor
  showCursor: null,

  // cursorWidth
  cursorWidth: 2.0,

  // cursorHeight
  cursorHeight: null,

  // cursorRadius
  cursorRadius: const Radius.circular(2.0),

  // cursorColor
  cursorColor: null,

  // keyboardAppearance
  keyboardAppearance: null,

  // scrollPadding
  scrollPadding: const EdgeInsets.all(20.0),

  // dragStartBehavior
  dragStartBehavior: DragStartBehavior.start,

  // enableInteractiveSelection
  enableInteractiveSelection: true,

  // selectionControls
  selectionControls: null,

  // onTap
  onTap: null,

  // scrollController
  scrollController: null,

  // scrollPhysics
  scrollPhysics: null,

  // autofillHints
  autofillHints: null,

  // restorationId
  restorationId: null,

  // stylusHandwritingEnabled
  stylusHandwritingEnabled: true,
)
*/
/*
================================================================================
🇧🇩 4. CUPERTINO TEXT STYLE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
*/

/*
TextStyle(
  color: null,
  fontFamily: null,
  fontSize: null,
  fontWeight: null,
  fontStyle: null,
  letterSpacing: null,
  wordSpacing: null,
  textBaseline: null,
  height: null,
  decoration: TextDecoration.none,
  decorationColor: null,
  decorationStyle: TextDecorationStyle.solid,
  decorationThickness: null,
)
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic CupertinoTextField

CupertinoTextField(
  placeholder: 'Enter text',
);

📌 B. With clear button

CupertinoTextField(
  placeholder: 'Type here',
  clearButtonMode: OverlayVisibilityMode.editing,
);

📌 C. Obscure (password)

CupertinoTextField(
  placeholder: 'Password',
  obscureText: true,
);

📌 D. Multiline

CupertinoTextField(
  placeholder: 'Multiline input',
  maxLines: 5,
  minLines: 3,
);

📌 E. Important Related Widgets:
   - CupertinoTextField
   - CupertinoTextFormFieldRow
   - TextEditingController
   - CupertinoPageScaffold
   - CupertinoApp

📌 F. Practice Tasks:
   1. Show placeholder text.
   2. Test all clearButtonMode values.
   3. Try obscureText for password.
   4. Use maxLines/minLines for multiline.
   5. Add prefix/suffix widgets.

================================================================================
*/
