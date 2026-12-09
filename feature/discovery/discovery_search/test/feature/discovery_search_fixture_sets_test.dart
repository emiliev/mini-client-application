// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_type.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_search.dart';

void main() {
  group('''Search over the discovery fixture sets''', () {
    mcTestWidgets(
      '''Given the server_error set, a search shows the error with Retry''',
      (tester) async {
        await theBackendServes(tester, 'discovery.server_error');
        await iOpenTheSearch(tester);
        await iType(tester, 'spi');
        await iSee(tester, 'The search failed');
        await iSee(tester, 'The server had a problem. Please try again later.');
        await iSee(tester, 'Retry');
        await iTap(tester, 'Retry');
        await iSee(tester, 'The search failed');
        await theBackendAnsweredWith(tester, 'GET /v1/search', 500);
      },
      tags: ['T-0046-AC2'],
    );
    mcTestWidgets('''Given the empty set, every name finds nothing''', (
      tester,
    ) async {
      await theBackendServes(tester, 'discovery.empty');
      await iOpenTheSearch(tester);
      await iType(tester, 'spi');
      await iSee(tester, 'No results');
      await iSee(
        tester,
        'Nothing matches “spi”. Check the spelling or try another name.',
      );
      await iDontSee(tester, 'Retry');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/search?q=spi');
    }, tags: ['T-0046-AC2']);
  });
}
