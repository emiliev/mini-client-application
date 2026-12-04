// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:store_promotions/store_promotions.dart';

import '../util/store_promotions_env.dart';

/// Usage: the app was asked to open promotion {'Autumn Clearance'}
///
/// The navigator contract: `openPromotion` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenPromotion(
  WidgetTester tester,
  String name,
) async {
  final navigator = promotionsNavigator();
  final id = PromotionId(promotionNamed(name).id);
  verify(() => navigator.openPromotion(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
