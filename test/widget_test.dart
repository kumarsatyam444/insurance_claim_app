import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:insurance_claim_app/main.dart';

void main() {
  testWidgets('App loads with dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify dashboard title is displayed
    expect(find.text('Insurance Claims'), findsWidgets);
  });
}
