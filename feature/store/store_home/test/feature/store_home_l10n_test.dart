// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/has_of_product_in_the_cart.dart';
import './step/i_open_the_store.dart';
import './step/i_open_the_store_at_category.dart';
import './step/i_scroll_the_category_to_the_end.dart';
import './step/i_scroll_through_the_whole_store.dart';
import './step/i_tap_in_the_section.dart';
import './step/the_deal_of_product_reads_struck_through_and.dart';
import './step/the_section_is_announced_as.dart';
import './step/the_section_is_ready.dart';
import './step/the_section_shows.dart';
import './step/the_section_shows_its_error_with_retry.dart';
import './step/the_sections_are.dart';

void main() {
  group('''The store in German and in the pseudo-locale''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'commerce.default');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''In German the sections, the deal prices and the cart are German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await hasOfProductInTheCart(
          tester,
          'reader@mini-client.test',
          2,
          500060,
        );
        await iOpenTheStore(tester);
        await theSectionsAre(
          tester,
          'Highlights, Angebote, Kategorien, Empfohlen, Dein Warenkorb',
        );
        await iSee(tester, 'Shop');
        await theDealOfProductReadsStruckThroughAnd(
          tester,
          501501,
          '10,83 €',
          '12,03 €',
          'Endet in 1 Tag',
        );
        await theDealOfProductReadsStruckThroughAnd(
          tester,
          502240,
          '11,89 €',
          '13,99 €',
          'Endet in 2 Tagen',
        );
        await theSectionShows(tester, 'cart', '2 Artikel');
        await theSectionShows(tester, 'cart', 'Summe 24,24 €');
        await theSectionShows(tester, 'categories', '60 Comics');
      },
      tags: ['T-0056-AC4', 'l10n'],
    );
    mcTestWidgets('''In German an empty and a failing section are German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await theBackendFailsWith(tester, 'GET /v1/store/deals', 'server_error');
      await iOpenTheStore(tester);
      await theSectionShows(
        tester,
        'deals',
        'Die Angebote konnten nicht geladen werden.',
      );
      await theSectionShows(tester, 'deals', 'Erneut versuchen');
      await theSectionShows(
        tester,
        'cart',
        'Melde dich an, um deinen Warenkorb zu sehen.',
      );
    }, tags: ['T-0056-AC4', 'l10n']);
    mcTestWidgets(
      '''In German a loading section is announced in a number-neutral phrase (review round)''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendHolds(tester, 'GET /v1/store/deals');
        await theBackendHolds(tester, 'GET /v1/me/cart');
        await iOpenTheStore(tester);
        await theAppSends(tester, 'GET /v1/me/cart');
        await theSectionIsAnnouncedAs(
          tester,
          'deals',
          'Wird geladen: Angebote',
        );
        await theSectionIsAnnouncedAs(
          tester,
          'cart',
          'Wird geladen: Dein Warenkorb',
        );
        await theBackendReleases(tester, 'GET /v1/store/deals');
        await theBackendReleases(tester, 'GET /v1/me/cart');
        await theSectionIsReady(tester, 'deals');
      },
      tags: ['T-0056-AC4', 'l10n'],
    );
    mcTestWidgets('''In German the category page is German''', (tester) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheStoreAtCategory(tester, 'nope');
      await iSee(tester, 'Diese Kategorie gibt es im Shop nicht');
      await iSee(tester, 'Kategorie');
    }, tags: ['T-0056-AC4', 'l10n']);
    mcTestWidgets('''In English the deal prices are formatted from cents''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheStore(tester);
      await theDealOfProductReadsStruckThroughAnd(
        tester,
        501501,
        '€10.83',
        '€12.03',
        'Ends in 1 day',
      );
      await theDealOfProductReadsStruckThroughAnd(
        tester,
        500280,
        '€5.11',
        '€10.22',
        'Ends in 8 days',
      );
    }, tags: ['T-0056-AC4', 'l10n']);
    mcTestWidgets(
      '''The pseudo-locale renders the store without overflow (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await hasOfProductInTheCart(
          tester,
          'reader@mini-client.test',
          2,
          500060,
        );
        await iOpenTheStore(tester);
        await iScrollThroughTheWholeStore(tester);
        await nothingOverflows(tester);
        await iSee(tester, '[Šţóŕé ~~]');
        await iTapInTheSection(tester, 'Heroes', 'categories');
        await nothingOverflows(tester);
        await iScrollTheCategoryToTheEnd(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0056-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders the store without overflow (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await hasOfProductInTheCart(
          tester,
          'reader@mini-client.test',
          2,
          500060,
        );
        await iOpenTheStore(tester);
        await iScrollThroughTheWholeStore(tester);
        await nothingOverflows(tester);
        await iSee(tester, '[Šţóŕé ~~]');
        await iTapInTheSection(tester, 'Heroes', 'categories');
        await nothingOverflows(tester);
        await iScrollTheCategoryToTheEnd(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0056-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders every section's error and the sign-in offer without overflow (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await iScrollThroughTheWholeStore(tester);
        await nothingOverflows(tester);
        await theSectionShowsItsErrorWithRetry(tester, 'deals');
      },
      tags: ['T-0056-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders every section's error and the sign-in offer without overflow (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await theBackendRunsTheScenario(tester, 'commerce.server_error');
        await iOpenTheStore(tester);
        await iScrollThroughTheWholeStore(tester);
        await nothingOverflows(tester);
        await theSectionShowsItsErrorWithRetry(tester, 'deals');
      },
      tags: ['T-0056-AC4', 'l10n'],
    );
  });
}
