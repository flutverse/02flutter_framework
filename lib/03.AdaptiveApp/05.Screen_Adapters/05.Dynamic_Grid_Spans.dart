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
          title: const Text('Dynamic Grid Spans'),
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
        body: GridView(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 250,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          children: List.generate(
            12,
            (index) => Container(
              color: Colors.teal.shade100,
              alignment: Alignment.center,
              child: Text(
                'Item ${index + 1}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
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
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে SliverGridDelegateWithMaxCrossAxisExtent ব্যবহার করে
dynamic grid তৈরি করা হয়েছে।

- Grid item-এর সর্বোচ্চ cross-axis extent: 250 logical pixels।
- Screen width অনুযায়ী column সংখ্যা পরিবর্তিত হবে।
- Grid item-এর aspect ratio: 1:1।
- Horizontal এবং vertical spacing: 12 pixels।

এখানে নির্দিষ্ট column সংখ্যা দেওয়া হয়নি।
Flutter available width অনুযায়ী column সংখ্যা নির্ধারণ করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. MaterialApp

   - Application-এর Material Design environment তৈরি করে।

2. Scaffold

   - AppBar এবং body-এর মতো standard page structure প্রদান করে।

3. GridView

   - Children-কে scrollable grid layout-এ প্রদর্শন করে।
   - এখানে 12টি item তৈরি করা হয়েছে।

4. SliverGridDelegateWithMaxCrossAxisExtent

   - প্রতিটি grid tile-এর maximum cross-axis extent নির্ধারণ করে।
   - Available width অনুযায়ী column সংখ্যা নির্ধারণে সাহায্য করে।

5. maxCrossAxisExtent

   - একটি grid tile-এর cross-axis direction-এ সর্বোচ্চ extent নির্ধারণ করে।
   - Vertical grid-এ এটি সাধারণত item-এর সর্বোচ্চ width।

6. mainAxisSpacing

   - Main axis বরাবর grid item-এর মধ্যবর্তী spacing নির্ধারণ করে।
   - Vertical grid-এ এটি vertical spacing।

7. crossAxisSpacing

   - Cross axis বরাবর grid item-এর মধ্যবর্তী spacing নির্ধারণ করে।
   - Vertical grid-এ এটি horizontal spacing।

8. childAspectRatio

   - Grid tile-এর width ও height-এর অনুপাত নির্ধারণ করে।
   - 1 হলে tile square হয়।

9. List.generate

   - 12টি grid item তৈরি করে।
   - প্রতিটি item-এর জন্য আলাদা index পাওয়া যায়।

================================================================================
03. LEARNING TOPIC / DYNAMIC GRID SPANS
================================================================================

📌 Dynamic Grid Layout কী?

Dynamic Grid Layout হলো এমন একটি responsive layout technique
যেখানে available screen width অনুযায়ী grid item-এর সংখ্যা
এবং আকার পরিবর্তিত হয়।

উদাহরণ:

- Mobile: কম সংখ্যক column।
- Tablet: তুলনামূলক বেশি column।
- Desktop: আরও বেশি column।

📌 Dynamic Grid Spans কি Flutter Widget?

না।

Dynamic Grid Spans কোনো নির্দিষ্ট Flutter Widget, Class বা Enum নয়।
এটি responsive grid layout তৈরির একটি ধারণা।

Flutter-এর GridView এবং SliverGridDelegate ব্যবহার করে
এই ধরনের layout তৈরি করা যায়।

📌 1. Cross Axis এবং Main Axis

Vertical Grid-এর ক্ষেত্রে:

- Main Axis = Vertical direction।
- Cross Axis = Horizontal direction।

Horizontal Grid-এর ক্ষেত্রে:

- Main Axis = Horizontal direction।
- Cross Axis = Vertical direction।

📌 2. maxCrossAxisExtent

এটি প্রতিটি grid tile-এর সর্বোচ্চ cross-axis extent নির্ধারণ করে।

উদাহরণ:

maxCrossAxisExtent: 250

এর অর্থ:
- প্রতিটি tile-এর cross-axis extent সর্বোচ্চ 250।
- Available width বেশি হলে অতিরিক্ত column তৈরি হতে পারে।
- Available width কম হলে column সংখ্যা কমে যায়।

📌 3. Grid Item Width

Vertical grid-এর ক্ষেত্রে item width সাধারণত নির্ভর করে:

- Available grid width
- Column সংখ্যা
- crossAxisSpacing

📌 4. childAspectRatio

childAspectRatio হলো:

Width / Height

উদাহরণ:

| Aspect Ratio | Tile Shape |
|---|---|
| 1.0 | Square |
| 1.5 | Wide |
| 0.75 | Tall |
| 2.0 | Extra Wide |

📌 5. GridView.count এবং GridView.extent

GridView.count:
- নির্দিষ্ট crossAxisCount ব্যবহার করে।
- Column সংখ্যা আগে থেকেই নির্ধারিত থাকে।

GridView.extent:
- সর্বোচ্চ cross-axis extent অনুযায়ী grid তৈরি করে।
- Available space অনুযায়ী column সংখ্যা পরিবর্তিত হয়।

📌 6. SliverGridDelegateWithMaxCrossAxisExtent

এটি GridView-এর gridDelegate হিসেবে ব্যবহৃত হয়।

এর মাধ্যমে:
- Maximum tile extent নির্ধারণ করা যায়।
- Main axis spacing নির্ধারণ করা যায়।
- Cross axis spacing নির্ধারণ করা যায়।
- Child aspect ratio নির্ধারণ করা যায়।

================================================================================
04. MAIN API REFERENCE
================================================================================

1. GridView

   Constructor:
   GridView({
     Key? key,
     Axis scrollDirection = Axis.vertical,
     bool reverse = false,
     ScrollController? controller,
     bool? primary,
     ScrollPhysics? physics,
     bool shrinkWrap = false,
     EdgeInsetsGeometry? padding,
     required SliverGridDelegate gridDelegate,
     List<Widget> children = const <Widget>[],
     // Additional parameters
   })

   Important Properties:
   - scrollDirection
   - reverse
   - controller
   - primary
   - physics
   - shrinkWrap
   - padding
   - gridDelegate
   - children

2. GridView.count

   - নির্দিষ্ট column সংখ্যা ব্যবহার করে grid তৈরি করে।

   Important Parameters:
   - crossAxisCount
   - mainAxisSpacing
   - crossAxisSpacing
   - childAspectRatio
   - children

3. GridView.extent

   - Maximum cross-axis extent ব্যবহার করে grid তৈরি করে।

   Important Parameters:
   - maxCrossAxisExtent
   - mainAxisSpacing
   - crossAxisSpacing
   - childAspectRatio
   - children

4. SliverGridDelegateWithMaxCrossAxisExtent

   Constructor:
   SliverGridDelegateWithMaxCrossAxisExtent({
     required double maxCrossAxisExtent,
     double mainAxisSpacing = 0.0,
     double crossAxisSpacing = 0.0,
     double childAspectRatio = 1.0,
     double? mainAxisExtent,
   })

   Important Properties:
   - maxCrossAxisExtent
   - mainAxisSpacing
   - crossAxisSpacing
   - childAspectRatio
   - mainAxisExtent

5. SliverGridDelegateWithFixedCrossAxisCount

   - নির্দিষ্ট column সংখ্যা ব্যবহার করে grid layout তৈরি করে।

   Important Properties:
   - crossAxisCount
   - mainAxisSpacing
   - crossAxisSpacing
   - childAspectRatio
   - mainAxisExtent

================================================================================
05. RELATED API REFERENCE
================================================================================

1. LayoutBuilder

   - Parent constraints অনুযায়ী responsive layout তৈরি করে।

2. BoxConstraints

   - Minimum এবং maximum width ও height নির্ধারণ করে।

3. SliverGridDelegate

   - Grid-এর layout configuration নির্ধারণ করে।

4. SliverGridDelegateWithMaxCrossAxisExtent

   - Maximum tile extent অনুযায়ী grid layout তৈরি করে।

5. SliverGridDelegateWithFixedCrossAxisCount

   - Fixed column count অনুযায়ী grid layout তৈরি করে।

6. GridView.builder

   - বড় বা dynamic grid efficiently তৈরি করতে সাহায্য করে।

7. GridView.count

   - Fixed column count-এর grid তৈরি করে।

8. GridView.extent

   - Maximum cross-axis extent অনুযায়ী grid তৈরি করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Maximum Extent Practice

   - maxCrossAxisExtent: 150 ব্যবহার করুন।
   - maxCrossAxisExtent: 200 ব্যবহার করুন।
   - maxCrossAxisExtent: 300 ব্যবহার করুন।
   - Column সংখ্যার পরিবর্তন পর্যবেক্ষণ করুন।

B. Spacing Practice

   - mainAxisSpacing পরিবর্তন করুন।
   - crossAxisSpacing পরিবর্তন করুন।
   - Grid item-এর মধ্যবর্তী দূরত্ব পর্যবেক্ষণ করুন।

C. Aspect Ratio Practice

   - childAspectRatio: 1.0 ব্যবহার করুন।
   - childAspectRatio: 1.5 ব্যবহার করুন।
   - childAspectRatio: 0.75 ব্যবহার করুন।

D. GridView Comparison

   - GridView.count দিয়ে fixed-column grid তৈরি করুন।
   - GridView.extent দিয়ে dynamic-column grid তৈরি করুন।
   - দুইটির পার্থক্য পর্যবেক্ষণ করুন।

E. Dynamic Grid Practice

   - Mobile, Tablet এবং Desktop-এ পরীক্ষা করুন।
   - Browser window resize করে দেখুন।
   - বিভিন্ন width-এ grid item-এর পরিবর্তন পর্যবেক্ষণ করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- GridView
- SliverGridDelegate
- SliverGridDelegateWithMaxCrossAxisExtent
- SliverGridDelegateWithFixedCrossAxisCount
- SliverGrid
- SliverChildListDelegate
- SliverChildBuilderDelegate
- LayoutBuilder
- BoxConstraints
- Container
- Card
- AspectRatio
- Padding

================================================================================
08. PRACTICE TASKS
================================================================================

1. Dynamic Grid Layout কী ব্যাখ্যা করুন।
2. Main Axis এবং Cross Axis-এর পার্থক্য লিখুন।
3. maxCrossAxisExtent কীভাবে কাজ করে?
4. GridView.count এবং GridView.extent-এর পার্থক্য লিখুন।
5. maxCrossAxisExtent: 200 দিয়ে grid তৈরি করুন।
6. childAspectRatio পরিবর্তন করে পরীক্ষা করুন।
7. mainAxisSpacing এবং crossAxisSpacing পরিবর্তন করুন।
8. GridView.builder দিয়ে একই grid তৈরি করুন।
9. Mobile, Tablet এবং Desktop-এ পরীক্ষা করুন।
10. একটি responsive product gallery তৈরি করুন।

================================================================================
*/
