import 'package:flutter_test/flutter_test.dart';
import 'package:dental_clinic/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DentalClinicApp());
    expect(find.byType(DentalClinicApp), findsOneWidget);
  });
}