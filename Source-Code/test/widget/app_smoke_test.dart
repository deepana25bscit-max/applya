import 'package:applya/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('APPLYA skeleton app renders title', (WidgetTester tester) async {
    await tester.pumpWidget(const ApplyaApp());

    expect(
      find.text('APPLYA — Government Services Application Organizer'),
      findsOneWidget,
    );
  });
}
