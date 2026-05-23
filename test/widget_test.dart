import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valutakg/app/valuta_kg_app.dart';

void main() {
  testWidgets('renders crypto home screen and toggles theme', (tester) async {
    await tester.pumpWidget(const ValutaKgApp());

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Portfolio'), findsOneWidget);
    expect(find.text('Recently Risen'), findsOneWidget);

    await tester.drag(find.byType(ListView).first, const Offset(0, -300));
    await tester.pump();

    expect(find.text('Market Watch'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.light_mode_rounded));
    await tester.pump();

    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
  });
}
