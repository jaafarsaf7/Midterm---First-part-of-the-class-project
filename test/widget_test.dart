import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:first_app/main.dart';

void main() {
  testWidgets('toggles message when button is pressed', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const ToggleApp());

    // Initial state shows the first message
    expect(find.text('Hello from Flutter. Keep going.'), findsOneWidget);
    expect(find.text('Switch flipped. You got this.'), findsNothing);

    // Tap the toggle button
    await tester.tap(find.text('Toggle Message'));
    await tester.pump();

    // Message should switch
    expect(find.text('Hello from Flutter. Keep going.'), findsNothing);
    expect(find.text('Switch flipped. You got this.'), findsOneWidget);
  });
}
