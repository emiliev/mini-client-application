// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/help_glossary_env.dart';

/// Usage: the terms list shows {48} terms
///
/// The grid's item count: every loaded term, on screen or not.
Future<void> theTermsListShowsTerms(
  WidgetTester tester,
  int count,
) async => expect(termsShown(tester), count);
