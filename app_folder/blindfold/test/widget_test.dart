import 'package:flutter_test/flutter_test.dart';
import 'package:dristikon/main.dart';
import 'package:dristikon/services/voice_service.dart';

void main() {
  testWidgets('Dristikon app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const DristikonApp());

    // Verify that the title and key components render
    if (VoiceService.instance.isBengali) {
      expect(find.text('দৃষ্টিকোণ'), findsOneWidget);
      expect(find.text('অবস্ট্যাকল মোড'), findsOneWidget);
      expect(find.text('কারেন্সি রিডার'), findsOneWidget);
    } else {
      expect(find.text('DRISTIKON'), findsOneWidget);
      expect(find.text('Obstacle Avoidance'), findsOneWidget);
      expect(find.text('Currency Reader'), findsOneWidget);
    }
  });
}
