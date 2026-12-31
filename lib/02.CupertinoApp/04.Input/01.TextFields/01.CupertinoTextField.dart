// File: 01.CupertinoTextField.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoTextFieldApp());

class CupertinoTextFieldApp extends StatelessWidget {
  const CupertinoTextFieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: TextFieldPage(),
    );
  }
}

class TextFieldPage extends StatefulWidget {
  const TextFieldPage({super.key});

  @override
  State<TextFieldPage> createState() => _TextFieldPageState();
}

class _TextFieldPageState extends State<TextFieldPage> {
  late final TextEditingController _controller;
  String _submittedText = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: 'hello@example.com');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('CupertinoTextField'),
      ),
      child: SafeArea(
        child: Center(
          child: SizedBox(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CupertinoTextField(
                  controller: _controller,
                  placeholder: 'Email address',
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  clearButtonMode: OverlayVisibilityMode.editing,
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 12, right: 8),
                    child: Icon(CupertinoIcons.mail),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: CupertinoColors.secondarySystemFill,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  onSubmitted: (value) {
                    setState(() => _submittedText = value);
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  _submittedText.isEmpty
                      ? 'Submit the text using the keyboard.'
                      : 'Submitted: $_submittedText',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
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
CupertinoTextField দিয়ে iOS-style text input তৈরি করা হয়েছে। Controller
StatefulWidget-এর initState-এ তৈরি এবং dispose-এ release করা হয়েছে। Keyboard-এর
Done action চাপলে submitted text নিচে দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoTextField এক বা একাধিক line-এর text input নিতে পারে।
2. TextEditingController text ও selection নিয়ন্ত্রণ করে।
3. controller initState-এ তৈরি এবং dispose-এ dispose করা হয়েছে।
4. keyboardType email keyboard দেখাতে সাহায্য করে।
5. clearButtonMode editing অবস্থায় clear button দেখায়।
6. onSubmitted keyboard action-এর সময় text গ্রহণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTEXTFIELD
================================================================================
CupertinoTextField হলো iOS design-এর text input widget। এটি Material TextField-এর
Cupertino counterpart। Placeholder, keyboard, input formatting, prefix/suffix,
cursor, decoration এবং callback configure করা যায়। Controller ব্যবহার করলে
তার lifecycle পরিচালনা করতে হবে; শুধু onChanged লাগলে controller আবশ্যক নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- controller: TextEditingController?; text ও selection নিয়ন্ত্রণ করে।
- focusNode: FocusNode?; focus নিয়ন্ত্রণ করে।
- placeholder: String?; empty field-এর hint।
- placeholderStyle: TextStyle?; placeholder style।
- keyboardType: TextInputType; keyboard type।
- textInputAction: TextInputAction?; keyboard action।
- textCapitalization: TextCapitalization; capitalization behavior।
- style: TextStyle; input text style।
- decoration: BoxDecoration?; field decoration।
- padding: EdgeInsetsGeometry; internal padding।
- prefix / suffix: Widget?; field-এর শুরু/শেষের widget।
- clearButtonMode: OverlayVisibilityMode; clear button visibility।
- maxLength: int?; সর্বোচ্চ character count।
- obscureText: bool; input hide করে।
- enabled: bool; input সক্রিয় কি না।
- readOnly: bool; edit বন্ধ রেখে text দেখায়।
- onChanged: ValueChanged<String>?; text পরিবর্তনের callback।
- onSubmitted: ValueChanged<String>?; submit callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- TextEditingController: text editing state নিয়ন্ত্রণ করে।
- FocusNode: focus state নিয়ন্ত্রণ করে।
- TextInputType: keyboard type নির্বাচন করে।
- TextInputAction: keyboard action নির্বাচন করে।
- TextCapitalization: capitalization policy।
- OverlayVisibilityMode: prefix/suffix/clear overlay visibility।
- TextSelection: selected text range।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- obscureText true করে password field তৈরি করুন।
- maxLength ও inputFormatters ব্যবহার করে input সীমিত করুন।
- focusNode দিয়ে focus request ও traversal পরীক্ষা করুন।
- prefix এবং suffix icon-এর layout পরীক্ষা করুন।
- controller ব্যবহার করলে সবসময় dispose করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTextField
- TextEditingController
- FocusNode
- TextInputType
- TextInputAction
- TextInputFormatter
- OverlayVisibilityMode
- CupertinoFormRow

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Email field-কে password field-এ পরিবর্তন করুন।
2. prefix-এর সঙ্গে suffix action যোগ করুন।
3. maxLength 30 করে পরীক্ষা করুন।
4. onChanged দিয়ে live character count দেখান।
5. দ্বিতীয় field যোগ করে next/done keyboard action পরীক্ষা করুন।
================================================================================
*/