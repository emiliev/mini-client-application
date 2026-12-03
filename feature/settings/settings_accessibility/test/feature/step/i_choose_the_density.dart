import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

/// Usage: I choose the density {'Compact'}
///
/// Taps the density choice labelled [label].
Future<void> iChooseTheDensity(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(ChoiceChip, label));
  await mcSettle(tester);
}
