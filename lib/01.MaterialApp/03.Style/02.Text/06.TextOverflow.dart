import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextOverflowPracticeApp());

class TextOverflowPracticeApp extends StatelessWidget {
  const TextOverflowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const longText = 'This is a very long text that cannot fit in this width';

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('TextOverflow Practice')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _OverflowExample(
              label: 'clip',
              overflow: TextOverflow.clip,
              text: longText,
            ),
            _OverflowExample(
              label: 'ellipsis',
              overflow: TextOverflow.ellipsis,
              text: longText,
            ),
            _OverflowExample(
              label: 'fade',
              overflow: TextOverflow.fade,
              text: longText,
            ),
            _OverflowExample(
              label: 'visible',
              overflow: TextOverflow.visible,
              text: longText,
            ),
          ],
        ),
      ),
    );
  }
}

class _OverflowExample extends StatelessWidget {
  const _OverflowExample({
    required this.label,
    required this.overflow,
    required this.text,
  });

  final String label;
  final TextOverflow overflow;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Container(
            width: 180,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.teal),
            ),
            child: Text(
              text,
              maxLines: 1,
              softWrap: false,
              overflow: overflow,
            ),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. TEXTOVERFLOW – CONCEPT
================================================================================

📌 TextOverflow কী?
   - Text বা RichText-এর visual overflow কীভাবে handle হবে তা নির্ধারণ করে।
   - এটি Widget নয়; Text.overflow, RichText.overflow বা TextStyle.overflow-এ
     ব্যবহৃত enum।
   - Parent-এর constraints এবং maxLines/softWrap-এর সঙ্গে এর behavior সম্পর্কিত।

📌 চারটি behavior:
   1. clip: Container boundary-তে overflowing text clip করে।
   2. fade: Overflowing text transparent হয়ে fade out হয়।
   3. ellipsis: Overflow indicate করতে ellipsis (…) দেখায়।
   4. visible: Text container-এর বাইরে render হতে পারে।

📌 Important default:
   - Text.overflow null হলে TextStyle.overflow, তারপর DefaultTextStyle.overflow
     ব্যবহার হয়।
   - DefaultTextStyle-এর default overflow হলো TextOverflow.clip।
   - TextOverflow.visible default নয়।

📌 Related Text parameters:
   - maxLines: সর্বোচ্চ visible line সংখ্যা।
   - softWrap: Soft line break-এ text wrap করবে কি না।
   - overflow: Visual overflow handling।
   - width constraints: Text-এর available width নির্ধারণ করে।

================================================================================
🇧🇩 2. TEXTOVERFLOW – ENUM VALUES
================================================================================

1. TextOverflow.clip
   - Container boundary-তে overflowing text clip করে।

2. TextOverflow.fade
   - Overflowing text transparent/fade করে।

3. TextOverflow.ellipsis
   - Overflowed text-এর জায়গায় ellipsis (…) দেখায়।

4. TextOverflow.visible
   - Overflowing text container-এর বাইরে render করে।

================================================================================
🇧🇩 3. TEXTOVERFLOW – ENUM PROPERTIES
================================================================================

1. index → int
   - Enum value-এর numeric identifier।

2. name → String
   - Enum value-এর নাম।

3. hashCode → int
   - Object hash code।

📌 Static member:
   - TextOverflow.values → List<TextOverflow>
   - সব enum value-এর constant list; এটি instance property নয়।

================================================================================
🇧🇩 4. TEXTOVERFLOW – INHERITED ENUM METHODS AND OPERATORS
================================================================================

1. toString() → String
   - Enum value-এর string representation।

2. operator ==(Object other) → bool
   - দুইটি enum value equal কি না পরীক্ষা করে।

📌 TextOverflow-এর নিজস্ব interpolation method নেই।

================================================================================
🇧🇩 5. RELATED API AND EXTRA LEARNING
================================================================================

📌 A. One-line ellipsis

const SizedBox(
  width: 160,
  child: Text(
    'A long text that may overflow',
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
  ),
);

📌 B. Multi-line ellipsis

const SizedBox(
  width: 180,
  child: Text(
    'A long paragraph that wraps across multiple lines and then truncates.',
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
  ),
);

📌 C. Fade with wrapping

const SizedBox(
  width: 180,
  child: Text(
    'A long paragraph that wraps and fades at the overflow edge.',
    maxLines: 2,
    overflow: TextOverflow.fade,
  ),
);

📌 D. TextStyle overflow

const Text(
  'Text style overflow',
  style: TextStyle(overflow: TextOverflow.ellipsis),
);

📌 Related APIs:
   - Text.maxLines
   - Text.softWrap
   - Text.overflow
   - TextStyle.overflow
   - DefaultTextStyle.overflow
   - RichText.overflow
   - TextWidthBasis

📌 Practice Tasks:
   1. clip, fade, ellipsis ও visible compare করো।
   2. maxLines 1, 2 ও 3 দিয়ে পরীক্ষা করো।
   3. softWrap true/false করে fade behavior compare করো।
   4. TextStyle.overflow ও Text.overflow-এর precedence পরীক্ষা করো।
   5. Parent width পরিবর্তন করে overflow behavior observe করো।
   6. TextOverflow.values iterate করে enum names দেখাও।
   7. Long title ও card description-এর জন্য suitable overflow behavior নির্বাচন করো।

================================================================================
*/
