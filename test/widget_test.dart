import 'package:flutter_test/flutter_test.dart';
import 'package:stok_barang/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const InvenzaApp());

    // Verify that the splash screen displays the app title.
    expect(find.text('INVENZA'), findsOneWidget);

    // Tap the 'Selanjutnya' button and trigger a frame.
    await tester.tap(find.text('Selanjutnya'));
    await tester.pumpAndSettle();

    // Verify that tapping the button navigates to LoginPage (look for the 'MASUK' button)
    expect(find.text('MASUK'), findsOneWidget, reason: 'Expected to find the MASUK button on the Login page after pressing Selanjutnya');
  });
}
