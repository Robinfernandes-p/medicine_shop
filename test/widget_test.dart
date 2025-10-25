import 'package:flutter_test/flutter_test.dart';
import 'package:presai/main.dart';

void main() {
  testWidgets('Telyra app loads homepage', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(TelyraApp());

    // Wait for any animations or async tasks
    await tester.pumpAndSettle();

    // Check for TELYRA title
    expect(find.text('TELYRA'), findsOneWidget);

    // Check for Upload Prescription button
    expect(find.text('Upload Prescription'), findsOneWidget);
  });
}
