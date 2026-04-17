import 'package:flutter_test/flutter_test.dart';

import 'package:ai_study_app/main.dart';

void main() {
  testWidgets('Home screen shows main actions', (WidgetTester tester) async {
    await tester.pumpWidget(const AIStudyAssistantApp());

    expect(find.text('AI Study Assistant'), findsOneWidget);
    expect(find.text('Ask Question'), findsOneWidget);
    expect(find.text('Saved Notes'), findsOneWidget);
  });
}
