import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Centering Constrained Lists'),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              children: const <Widget>[
                Card(
                  child: ListTile(
                    title: Text('Item A'),
                    subtitle: Text('First list item'),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text('Item B'),
                    subtitle: Text('Second list item'),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text('Item C'),
                    subtitle: Text('Third list item'),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text('Item D'),
                    subtitle: Text('Fourth list item'),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text('Item E'),
                    subtitle: Text('Fifth list item'),
                  ),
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
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে তিনটি গুরুত্বপূর্ণ Widget ব্যবহার করা হয়েছে:

1. Center
   - List-কে screen-এর মাঝখানে position করে।

2. ConstrainedBox
   - List-এর সর্বোচ্চ width 600 logical pixels নির্ধারণ করে।

3. ListView
   - একাধিক item vertically scrollable list হিসেবে প্রদর্শন করে।

বড় screen-এ List-এর width সর্বোচ্চ 600 pixels থাকবে।
ছোট screen-এ available width অনুযায়ী List সংকুচিত হবে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MaterialApp

   - Application-এর Material Design environment তৈরি করে।
   - home property দিয়ে প্রথম screen নির্ধারণ করা হয়েছে।

2. Scaffold

   - AppBar এবং body-এর মতো standard page structure প্রদান করে।

3. Center

   - Child widget-কে available space-এর মাঝখানে position করে।
   - Horizontal এবং vertical দুই দিকেই center করে।

4. ConstrainedBox

   - Child widget-এর জন্য additional size constraints নির্ধারণ করে।
   - এখানে maxWidth: 600 দেওয়া হয়েছে।

5. BoxConstraints

   - Widget-এর minimum এবং maximum width ও height নির্ধারণ করে।
   - এখানে শুধু maximum width নির্ধারণ করা হয়েছে।

6. ListView

   - একাধিক child-কে scrollable list হিসেবে প্রদর্শন করে।
   - এখানে পাঁচটি Card child ব্যবহার করা হয়েছে।

7. Card

   - List item-কে Material card appearance দেয়।

8. ListTile

   - Standard list item layout তৈরি করে।
   - এখানে title এবং subtitle ব্যবহার করা হয়েছে।

================================================================================
03. LEARNING TOPIC / CENTERING CONSTRAINED LISTS
================================================================================

📌 Centering Constrained Lists কী?

Centering Constrained Lists হলো এমন একটি responsive layout
technique যেখানে একটি list-কে screen-এর মাঝখানে রাখা হয়
এবং তার maximum width সীমাবদ্ধ করা হয়।

এটি বিশেষভাবে বড় screen-এ content readability বজায় রাখতে
সাহায্য করে।

📌 1. Center

Center একটি alignment widget।

মূল কাজ:
- Child-কে horizontal center করা।
- Child-কে vertical center করা।
- Available space-এর মধ্যে child position করা।

📌 2. ConstrainedBox

ConstrainedBox child-এর size সীমাবদ্ধ করে।

উদাহরণ:

BoxConstraints(
  maxWidth: 600,
)

এর অর্থ:
- Child-এর width 600 pixels-এর বেশি হবে না।
- Parent যদি এর চেয়ে কম width দেয়, child সেই সীমার মধ্যে থাকবে।
- Parent-এর constraints-এর সঙ্গে এই constraints সমন্বয় করা হয়।

📌 3. maxWidth

maxWidth হলো maximum allowed width।

উদাহরণ:

| Screen Width | List Maximum Width |
|---|---:|
| 400 px | 400 px |
| 600 px | 600 px |
| 900 px | 600 px |
| 1200 px | 600 px |

📌 4. ListView

ListView একটি scrollable widget।

মূল বৈশিষ্ট্য:
- Vertical scrolling default।
- একাধিক child প্রদর্শন করতে পারে।
- Available height ব্যবহার করে।
- বড় content হলে scroll করা যায়।

📌 5. shrinkWrap

`shrinkWrap` ListView-এর একটি property।

Default:
- false

`shrinkWrap: false`:
- Available scrollable space ব্যবহার করে।
- সাধারণ bounded scrolling layout-এর জন্য উপযুক্ত।

`shrinkWrap: true`:
- Child content-এর প্রয়োজন অনুযায়ী scroll view-এর size নির্ধারণ করে।
- Nested scrollable বা unbounded layout-এর কিছু ক্ষেত্রে প্রয়োজন হতে পারে।
- অতিরিক্ত layout calculation-এর কারণে performance cost বাড়তে পারে।

এই উদাহরণে Scaffold body ListView-কে bounded height দেয়।
তাই shrinkWrap: true প্রয়োজন নেই।

📌 6. Responsive Behavior

এই layout-এর সুবিধা:

- Mobile: Available width অনুযায়ী list দেখায়।
- Tablet: Maximum width অতিক্রম করে না।
- Desktop: List মাঝখানে থাকে এবং অতিরিক্ত চওড়া হয় না।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. Center

   Constructor:
   Center({
     Key? key,
     double? widthFactor,
     double? heightFactor,
     Widget? child,
   })

   Properties:
   - widthFactor
   - heightFactor
   - child

2. ConstrainedBox

   Constructor:
   ConstrainedBox({
     Key? key,
     required BoxConstraints constraints,
     Widget? child,
   })

   Properties:
   - constraints
   - child

3. BoxConstraints

   Constructor:
   BoxConstraints({
     double minWidth = 0.0,
     double maxWidth = double.infinity,
     double minHeight = 0.0,
     double maxHeight = double.infinity,
   })

   Important Properties:
   - minWidth
   - maxWidth
   - minHeight
   - maxHeight

   Important Methods:
   - constrain()
   - constrainWidth()
   - constrainHeight()
   - loosen()
   - deflate()
   - enforce()
   - tighten()
   - isTight
   - isNormalized

4. ListView

   Important Constructors:
   - ListView()
   - ListView.builder()
   - ListView.separated()
   - ListView.custom()

   Important Properties:
   - children
   - itemExtent
   - itemExtentBuilder
   - prototypeItem
   - shrinkWrap
   - padding
   - scrollDirection
   - reverse
   - physics
   - controller
   - primary
   - cacheExtent

5. Card

   Important Properties:
   - color
   - elevation
   - margin
   - shape
   - child
   - clipBehavior

6. ListTile

   Important Properties:
   - title
   - subtitle
   - leading
   - trailing
   - selected
   - enabled
   - onTap
   - dense
   - contentPadding

================================================================================
05. RELATED API REFERENCE
================================================================================

1. Align
   - Child-কে নির্দিষ্ট alignment অনুযায়ী position করে।

2. SizedBox
   - নির্দিষ্ট width ও height নির্ধারণ করে।

3. LimitedBox
   - Unconstrained dimension-এর ক্ষেত্রে maximum size limit করে।

4. ConstrainedBox
   - Child-এর জন্য additional constraints প্রয়োগ করে।

5. UnconstrainedBox
   - নির্দিষ্ট axis-এ parent constraints শিথিল করে।

6. LayoutBuilder
   - Parent constraints অনুযায়ী responsive layout তৈরি করে।

7. MediaQuery
   - View-এর size এবং অন্যান্য display information প্রদান করে।

8. ListView.builder
   - বড় বা dynamic list efficiently তৈরি করতে সাহায্য করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Maximum Width Practice

   - maxWidth: 400 করে পরীক্ষা করুন।
   - maxWidth: 600 করে পরীক্ষা করুন।
   - maxWidth: 800 করে পরীক্ষা করুন।
   - বিভিন্ন screen width-এ ফলাফল তুলনা করুন।

B. Center Practice

   - Center-এর পরিবর্তে Align ব্যবহার করে পরীক্ষা করুন।
   - Alignment.centerLeft ব্যবহার করুন।
   - Alignment.centerRight ব্যবহার করুন।

C. ListView Practice

   - আরও Card যোগ করুন।
   - ListView-এর scrollDirection পরিবর্তন করুন।
   - ListView.builder দিয়ে একই list তৈরি করুন।

D. shrinkWrap Practice

   - shrinkWrap: true এবং false তুলনা করুন।
   - Nested ListView-এর মধ্যে ব্যবহার করে দেখুন।
   - Performance-এর পার্থক্য পর্যবেক্ষণ করুন।

E. Responsive Practice

   - Mobile, Tablet এবং Desktop-এ পরীক্ষা করুন।
   - Maximum width পরিবর্তন করে readability পর্যবেক্ষণ করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Center
- Align
- ConstrainedBox
- BoxConstraints
- ListView
- ListTile
- Card
- SizedBox
- LimitedBox
- UnconstrainedBox
- LayoutBuilder
- MediaQuery
- ScrollView
- ScrollController
- ScrollPhysics

================================================================================
08. PRACTICE TASKS
================================================================================

1. Center widget-এর কাজ ব্যাখ্যা করুন।
2. ConstrainedBox কীভাবে child-এর size সীমাবদ্ধ করে?
3. BoxConstraints-এর minWidth ও maxWidth-এর পার্থক্য লিখুন।
4. maxWidth: 400 দিয়ে list তৈরি করুন।
5. ListView-এর মধ্যে 20টি Card তৈরি করুন।
6. shrinkWrap true ও false-এর পার্থক্য পরীক্ষা করুন।
7. Center-এর পরিবর্তে Align ব্যবহার করুন।
8. Desktop screen-এ list-এর maximum width 600 বজায় রাখুন।
9. ListView.builder দিয়ে একই example তৈরি করুন।
10. Mobile, Tablet এবং Desktop-এ layout পরীক্ষা করুন।

================================================================================
*/
