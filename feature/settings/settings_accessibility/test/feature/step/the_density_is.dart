import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Usage: the density is {'Comfortable'}
///
/// The density choice labelled [label] is the selected one.
Future<void> theDensityIs(WidgetTester tester, String label) async {
  await tester.pump();
  final chip = tester.widget<ChoiceChip>(
    find.widgetWithText(ChoiceChip, label),
  );
  expect(chip.selected, isTrue, reason: 'the "$label" choice is selected');
}
