// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

import '../util/store_orders_env.dart';

/// Usage: I see the first {24} purchases in reference order with their bundled art
///
/// The grid holds exactly [count] purchases, and walking it with real drags
/// shows them as media cards in the fixture's reference order, each drawing the
/// bundled asset of its own cover (not the fallback).
Future<void> iSeeTheFirstPurchasesInReferenceOrderWithTheirBundledArt(
  WidgetTester tester,
  int count,
) async {
  expect(purchasesShown(tester), count, reason: 'the grid holds one page');
  final expected = defaultPurchases.take(count).toList();
  final seen = <String>[];
  for (var drags = 0; seen.length < count; drags++) {
    if (drags > 100) {
      fail('saw ${seen.length} of $count purchases after 100 drags: $seen');
    }
    final cards = find.descendant(
      of: find.byKey(purchasesGridKey),
      matching: find.byType(McMediaCard),
    );
    for (final element in cards.evaluate()) {
      final card = element.widget as McMediaCard;
      if (seen.contains(card.title) || seen.length >= count) {
        continue;
      }
      final record = expected[seen.length];
      expect(card.title, record.reference, reason: 'card ${seen.length + 1}');
      expect(card.image, record.cover, reason: '${record.reference} art');
      final image = find.descendant(
        of: find.byElementPredicate((e) => identical(e, element)),
        matching: find.byType(Image),
      );
      expect(
        tester.widget<Image>(image).image,
        bundledArtFor(record.cover),
        reason: '${record.reference} draws its bundled asset',
      );
      seen.add(card.title!);
    }
    if (seen.length < count) {
      await tester.drag(purchasesScrollable(), const Offset(0, -300));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
  expect(seen, [for (final c in expected) c.reference]);
}
