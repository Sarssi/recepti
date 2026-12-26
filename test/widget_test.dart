import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:raspored_ispiti/main.dart';

void main() {
  testWidgets('App shows recipes title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('TheMealDB рецепти'), findsOneWidget);
    expect(find.byIcon(Icons.shuffle), findsOneWidget);
    expect(find.byType(MyApp), findsOneWidget);
  });
}
