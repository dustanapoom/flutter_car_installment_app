import 'package:flutter_car_installment_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('opens the calculator, validates, calculates and resets', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(412, 920));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const FlutterCarInstallmentApp());

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('CAR INSTALLMENTS'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsNothing);

    final calculate = find.text('คำนวณ');
    await tester.ensureVisible(calculate);
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('กรุณาป้อนราคารถให้ถูกต้อง'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '600,000.00');
    await tester.enterText(fields.at(1), '20');
    await tester.tap(find.text('48'));
    await tester.enterText(fields.at(2), '3');
    await tester.ensureVisible(calculate);
    await tester.tap(calculate);
    await tester.pumpAndSettle();
    expect(find.text('11200.00'), findsOneWidget);

    final reset = find.text('ยกเลิก');
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    expect(find.text('11200.00'), findsNothing);
    for (final field in tester.widgetList<TextField>(fields)) {
      expect(field.controller!.text, isEmpty);
    }
    final defaultTerm = find.ancestor(
      of: find.text('24'),
      matching: find.byType(Semantics),
    );
    expect(
      tester
          .widgetList<Semantics>(defaultTerm)
          .any((s) => s.properties.selected == true),
      isTrue,
    );
  });
}
