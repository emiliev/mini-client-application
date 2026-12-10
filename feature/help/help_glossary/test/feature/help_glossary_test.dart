// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_dont_see_the_term_preview.dart';
import './step/i_open_the_terms_list.dart';
import './step/i_scroll_the_terms_list_until_i_see.dart';
import './step/i_scroll_the_terms_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_terms_in_term_order_with_their_bundled_art.dart';
import './step/i_see_the_term_preview_for.dart';
import './step/the_app_was_asked_to_open_term.dart';
import './step/the_terms_list_keeps_its_scroll_position.dart';
import './step/the_terms_list_shows_terms.dart';

void main() {
  group('''Browse terms''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'editorial.terms');
    }

    mcTestWidgets('''The first page lists 24 terms in term order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTermsList(tester);
      await iSee(tester, 'Glossary');
      await theBackendReceived(tester, 'GET /v1/terms?offset=0&limit=24');
      await iSeeTheFirstTermsInTermOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-help_glossary-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheTermsList(tester);
      await iScrollTheTermsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/terms?offset=24&limit=24',
      );
      await theTermsListShowsTerms(tester, 48);
    }, tags: ['MC-help_glossary-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTermsList(tester);
      await iTap(tester, 'Annual cover');
      await iSeeTheTermPreviewFor(tester, 'Annual cover');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenTerm(tester, 'Annual cover');
    }, tags: ['MC-help_glossary-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTermsList(tester);
        await iScrollTheTermsListUntilISee(tester, 'Legacy edition');
        await iTap(tester, 'Legacy edition');
        await iSwipeBack(tester);
        await iDontSeeTheTermPreview(tester);
        await theTermsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-help_glossary-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/terms', 'server_error');
      await iOpenTheTermsList(tester);
      await iSee(tester, 'Terms could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Annual arc');
    }, tags: ['MC-help_glossary-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheTermsList(tester);
        await iTap(tester, 'Annual cover');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-help_glossary-06'],
    );
    mcTestWidgets(
      '''Tapping a term previews that term ('Annual arc', 'Annual arc')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTermsList(tester);
        await iTap(tester, 'Annual arc');
        await iSeeTheTermPreviewFor(tester, 'Annual arc');
      },
      tags: ['MC-help_glossary-08'],
    );
    mcTestWidgets(
      '''Tapping a term previews that term ('Annual cover', 'Annual cover')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTermsList(tester);
        await iTap(tester, 'Annual cover');
        await iSeeTheTermPreviewFor(tester, 'Annual cover');
      },
      tags: ['MC-help_glossary-08'],
    );
  });
}
