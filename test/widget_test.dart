import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_framework/main.dart';

void main() {
  testWidgets('Root app shows the lesson title', (WidgetTester tester) async {
    await tester.pumpWidget(const RootApp());

    expect(find.text('Text Widget Practice'), findsOneWidget);
    expect(find.text('হ্যালো Flutter! এটি একটি সম্পূর্ণ Text Widget প্রপার্টির বাস্তব উদাহরণ যা প্রতিটি প্যারামিটার প্রদর্শন করে।'), findsOneWidget);
  });
}
