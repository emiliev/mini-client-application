// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/store_promotions_env.dart';

/// Usage: the promotions list shows {48} promotions
///
/// The grid's item count: every loaded promotion, on screen or not.
Future<void> thePromotionsListShowsPromotions(
  WidgetTester tester,
  int count,
) async => expect(promotionsShown(tester), count);
