// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/the_button_is_disabled.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_body.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/has_a_list_of_comics.dart';
import './step/i_enter_as_the_name.dart';
import './step/i_move_up.dart';
import './step/i_open_the_reading_list_editor_for.dart';
import './step/i_pick.dart';
import './step/i_search_for.dart';
import './step/i_tap_in_the_picked_comics.dart';
import './step/list_of_holds_the_comics.dart';
import './step/list_of_is_named.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_comics_error_reads.dart';
import './step/the_description_field_shows.dart';
import './step/the_editor_completed_with_list.dart';
import './step/the_editor_has_not_ended.dart';
import './step/the_name_field_shows.dart';
import './step/the_picked_comics_are.dart';
import './step/the_reading_order_is.dart';
import './step/the_requests_to_the_list_went_in_the_order.dart';
import './step/the_save_error_reads.dart';
import './step/the_visibility_is.dart';

void main() {
  group('''Edit a reading list''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.default');
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'library.default');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
    }

    mcTestWidgets('''Editing loads the list and fills in every step''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingListEditorFor(tester, 'l-1');
      await iSee(tester, 'Edit reading list');
      await theNameFieldShows(tester, 'Spider-Verse Starter');
      await theDescriptionFieldShows(tester, 'Where to begin.');
      await theVisibilityIs(tester, 'Public');
      await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me/lists/l-1');
      await iTap(tester, 'Next');
      await thePickedComicsAre(
        tester,
        const bdd.DataTable([
          ['title'],
          ['Amber Chronicles #1'],
          ['Amber Frontier #1'],
          ['Amber Legacy #1'],
        ]),
      );
      await iTap(tester, 'Next');
      await theReadingOrderIs(
        tester,
        const bdd.DataTable([
          ['title'],
          ['Amber Chronicles #1'],
          ['Amber Frontier #1'],
          ['Amber Legacy #1'],
        ]),
      );
      await iSee(tester, 'Save changes');
    }, tags: ['T-0048-AC3', 'smoke']);
    mcTestWidgets(
      '''Saving without a change sends nothing and completes with the same id''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iTap(tester, 'Next');
        await iTap(tester, 'Next');
        await iTap(tester, 'Save changes');
        await theBackendReceivedRequestsFor(tester, 0, 'PUT /v1/me/lists/:id');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/lists/:id/items',
        );
        await theEditorCompletedWithList(tester, 'l-1');
        await theAppAnnouncedChangeTo(tester, 0, 'readingLists');
      },
      tags: ['T-0048-AC3'],
    );
    mcTestWidgets('''A new name sends only the details''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheReadingListEditorFor(tester, 'l-1');
      await iEnterAsTheName(tester, 'Spider-Verse Basics');
      await iTap(tester, 'Next');
      await iTap(tester, 'Next');
      await iTap(tester, 'Save changes');
      await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
      await theBackendReceivedWithTheBody(
        tester,
        'PUT /v1/me/lists/l-1',
        const bdd.DataTable([
          ['key', 'json'],
          ['name', '"Spider-Verse Basics"'],
          ['description', '"Where to begin."'],
          ['visibility', '"public"'],
        ]),
      );
      await theBackendReceivedRequestsFor(
        tester,
        0,
        'PUT /v1/me/lists/:id/items',
      );
      await theEditorCompletedWithList(tester, 'l-1');
      await listOfIsNamed(
        tester,
        'l-1',
        'reader@mini-client.test',
        'Spider-Verse Basics',
      );
      await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
    }, tags: ['T-0048-AC3']);
    mcTestWidgets('''A new order sends only the items''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheReadingListEditorFor(tester, 'l-1');
      await iTap(tester, 'Next');
      await iTap(tester, 'Next');
      await iMoveUp(tester, 'Amber Legacy #1');
      await iTap(tester, 'Save changes');
      await theBackendReceivedRequestsFor(tester, 0, 'PUT /v1/me/lists/:id');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'PUT /v1/me/lists/l-1/items',
      );
      await theBackendReceivedWithTheBody(
        tester,
        'PUT /v1/me/lists/l-1/items',
        const bdd.DataTable([
          ['key', 'json'],
          ['comicIds', '[500060, 500540, 501500]'],
        ]),
      );
      await theEditorCompletedWithList(tester, 'l-1');
      await listOfHoldsTheComics(
        tester,
        'l-1',
        'reader@mini-client.test',
        const bdd.DataTable([
          ['title'],
          ['Amber Chronicles #1'],
          ['Amber Legacy #1'],
          ['Amber Frontier #1'],
        ]),
      );
    }, tags: ['T-0048-AC3']);
    mcTestWidgets(
      '''Details and comics that both changed are both sent, the details first''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iTap(tester, 'Private');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await iTap(tester, 'Save changes');
        await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'PUT /v1/me/lists/l-1/items',
        );
        await theBackendReceivedWithTheBody(
          tester,
          'PUT /v1/me/lists/l-1/items',
          const bdd.DataTable([
            ['key', 'json'],
            ['comicIds', '[501500, 500540]'],
          ]),
        );
        await theRequestsToTheListWentInTheOrder(
          tester,
          const bdd.DataTable([
            ['route'],
            ['GET /v1/me/lists/l-1'],
            ['PUT /v1/me/lists/l-1'],
            ['PUT /v1/me/lists/l-1/items'],
          ]),
        );
        await theEditorCompletedWithList(tester, 'l-1');
        await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
      },
      tags: ['T-0048-AC3'],
    );
    mcTestWidgets(
      '''When the details saved and the comics failed, Retry sends only the comics''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'PUT /v1/me/lists/l-1/items',
          'server_error',
        );
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iEnterAsTheName(tester, 'Spider-Verse Basics');
        await iTap(tester, 'Next');
        await iTap(tester, 'Next');
        await iMoveUp(tester, 'Amber Legacy #1');
        await iTap(tester, 'Save changes');
        await theSaveErrorReads(
          tester,
          'The server had a problem. Please try again later.',
        );
        await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
        await theEditorHasNotEnded(tester);
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
        await theEditorCompletedWithList(tester, 'l-1');
        await listOfIsNamed(
          tester,
          'l-1',
          'reader@mini-client.test',
          'Spider-Verse Basics',
        );
        await listOfHoldsTheComics(
          tester,
          'l-1',
          'reader@mini-client.test',
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Legacy #1'],
            ['Amber Frontier #1'],
          ]),
        );
      },
      tags: ['T-0048-AC3', 'T-0048-AC2'],
    );
    mcTestWidgets(
      '''A list that is not the reader's shows that it was not found ('l-4')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-4');
        await iSee(tester, 'List not found');
        await iSee(tester, 'This reading list does not exist or is not yours.');
        await iDontSee(tester, 'Step 1 of 3');
        await iDontSee(tester, 'Retry');
        await theBackendReceivedRequestsFor(tester, 0, 'PUT /v1/me/lists/:id');
        await theEditorHasNotEnded(tester);
      },
      tags: ['T-0048-AC3'],
    );
    mcTestWidgets(
      '''A list that is not the reader's shows that it was not found ('l-999')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-999');
        await iSee(tester, 'List not found');
        await iSee(tester, 'This reading list does not exist or is not yours.');
        await iDontSee(tester, 'Step 1 of 3');
        await iDontSee(tester, 'Retry');
        await theBackendReceivedRequestsFor(tester, 0, 'PUT /v1/me/lists/:id');
        await theEditorHasNotEnded(tester);
      },
      tags: ['T-0048-AC3'],
    );
    mcTestWidgets(
      '''A list that fails to load explains the problem, and Retry recovers''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(tester, 'GET /v1/me/lists/l-1', 'offline');
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iSee(tester, 'The reading list could not be loaded');
        await iSee(tester, 'No connection. Check your network and try again.');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theNameFieldShows(tester, 'Spider-Verse Starter');
      },
      tags: ['T-0048-AC3', 'T-0048-AC2'],
    );
    mcTestWidgets('''A list holds at most 100 comics''', (tester) async {
      await bddSetUp(tester);
      await hasAListOfComics(tester, 'reader@mini-client.test', 100);
      await iOpenTheReadingListEditorFor(tester, 'l-5');
      await iTap(tester, 'Next');
      await iSearchFor(tester, 'Amber Fr');
      await iPick(tester, 'Amber Frontier #1');
      await theComicsErrorReads(tester, 'Pick at most 100 comics.');
      await theButtonIsDisabled(tester, 'Next');
      await iPick(tester, 'Amber Frontier #1');
      await iSee(tester, '100 comics picked');
      await iDontSee(tester, 'Pick at most 100 comics.');
    }, tags: ['T-0048-AC1']);
    mcTestWidgets('''A list without comics can still be renamed''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingListEditorFor(tester, 'l-3');
      await iTap(tester, 'Next');
      await iSee(tester, 'No comics picked yet');
      await iDontSee(tester, 'Pick at least one comic.');
      await iTap(tester, 'Back');
      await iEnterAsTheName(tester, 'Some day');
      await iTap(tester, 'Next');
      await iTap(tester, 'Next');
      await iTap(tester, 'Save changes');
      await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-3');
      await theBackendReceivedRequestsFor(
        tester,
        0,
        'PUT /v1/me/lists/:id/items',
      );
      await theEditorCompletedWithList(tester, 'l-3');
      await listOfIsNamed(tester, 'l-3', 'reader@mini-client.test', 'Some day');
    }, tags: ['T-0048-AC3']);
    mcTestWidgets(
      '''Removing every comic of a list is not a change the editor saves''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-2');
        await iTap(tester, 'Next');
        await iTapInThePickedComics(tester, 'Amber Chronicles #6');
        await iTapInThePickedComics(tester, 'Amber Chronicles #16');
        await theComicsErrorReads(tester, 'Pick at least one comic.');
        await theButtonIsDisabled(tester, 'Next');
      },
      tags: ['T-0048-AC3'],
    );
  });
}
