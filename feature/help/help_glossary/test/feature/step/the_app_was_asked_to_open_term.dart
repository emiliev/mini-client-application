// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:help_glossary/help_glossary.dart';
import 'package:mocktail/mocktail.dart';

import '../util/help_glossary_env.dart';

/// Usage: the app was asked to open term {'Annual cover'}
///
/// The navigator contract: `openTerm` with [term]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenTerm(
  WidgetTester tester,
  String term,
) async {
  final navigator = termsNavigator();
  final id = TermId(termTermed(term).id);
  verify(() => navigator.openTerm(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
