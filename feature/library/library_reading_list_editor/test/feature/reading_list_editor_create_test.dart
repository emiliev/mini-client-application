// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/the_button_is_disabled.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_bearer_of.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_body.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_am_on_step.dart';
import './step/i_enter_as_the_description.dart';
import './step/i_enter_as_the_name.dart';
import './step/i_move_up.dart';
import './step/i_open_the_reading_list_editor.dart';
import './step/i_pick.dart';
import './step/i_search_for.dart';
import './step/i_tap_in_the_picked_comics.dart';
import './step/list_of_holds_the_comics.dart';
import './step/list_of_is_named.dart';
import './step/signing_in_is_cancelled.dart';
import './step/signing_in_succeeds_as.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_comics_error_reads.dart';
import './step/the_editor_completed_with_list.dart';
import './step/the_editor_ended_without_a_list.dart';
import './step/the_editor_has_not_ended.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_picked_comics_are.dart';
import './step/the_reading_order_is.dart';
import './step/the_save_error_reads.dart';

void main() {
  group('''Create a reading list''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.default');
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'library.default');
    }

    mcTestWidgets(
      '''Three steps create a list with the comics in the chosen order''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iSee(tester, 'New reading list');
        await iAmOnStep(tester, 1);
        await iEnterAsTheName(tester, 'Amber reads');
        await iEnterAsTheDescription(tester, 'Where Amber begins.');
        await iTap(tester, 'Public');
        await iTap(tester, 'Next');
        await iAmOnStep(tester, 2);
        await iSearchFor(tester, 'Amber Chr');
        await iPick(tester, 'Amber Chronicles #1');
        await iPick(tester, 'Amber Chronicles #2');
        await iPick(tester, 'Amber Chronicles #3');
        await iSee(tester, '3 comics picked');
        await thePickedComicsAre(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Chronicles #2'],
            ['Amber Chronicles #3'],
          ]),
        );
        await iTap(tester, 'Next');
        await iAmOnStep(tester, 3);
        await iSee(tester, 'Amber reads');
        await iSee(tester, 'Where Amber begins.');
        await theReadingOrderIs(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Chronicles #2'],
            ['Amber Chronicles #3'],
          ]),
        );
        await iMoveUp(tester, 'Amber Chronicles #3');
        await theReadingOrderIs(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Chronicles #3'],
            ['Amber Chronicles #2'],
          ]),
        );
        await iTap(tester, 'Create list');
        await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/lists');
        await theBackendReceivedWithTheBody(
          tester,
          'POST /v1/me/lists',
          const bdd.DataTable([
            ['key', 'json'],
            ['name', '"Amber reads"'],
            ['description', '"Where Amber begins."'],
            ['visibility', '"public"'],
            ['comicIds', '[500060, 500062, 500061]'],
          ]),
        );
        await theBackendReceivedWithTheBearerOf(
          tester,
          'POST /v1/me/lists',
          'reader@mini-client.test',
        );
        await theBackendAnsweredWith(tester, 'POST /v1/me/lists', 201);
        await theEditorCompletedWithList(tester, 'l-5');
        await listOfIsNamed(
          tester,
          'l-5',
          'reader@mini-client.test',
          'Amber reads',
        );
        await listOfHoldsTheComics(
          tester,
          'l-5',
          'reader@mini-client.test',
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Chronicles #3'],
            ['Amber Chronicles #2'],
          ]),
        );
        await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
      },
      tags: ['T-0048-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''The name is sent trimmed, a private list is the default, and a picked comic can be dropped again''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, '  Weekend  ');
        await iTap(tester, 'Next');
        await iSearchFor(tester, 'Amber Fr');
        await iPick(tester, 'Amber Frontier #1');
        await iPick(tester, 'Amber Frontier #2');
        await iTapInThePickedComics(tester, 'Amber Frontier #1');
        await thePickedComicsAre(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Frontier #2'],
          ]),
        );
        await iPick(tester, 'Amber Frontier #2');
        await iSee(tester, 'No comics picked yet');
        await iPick(tester, 'Amber Frontier #3');
        await iTap(tester, 'Next');
        await iTap(tester, 'Create list');
        await theBackendReceivedWithTheBody(
          tester,
          'POST /v1/me/lists',
          const bdd.DataTable([
            ['key', 'json'],
            ['name', '"Weekend"'],
            ['description', '""'],
            ['visibility', '"private"'],
            ['comicIds', '[501502]'],
          ]),
        );
        await theEditorCompletedWithList(tester, 'l-5');
      },
      tags: ['T-0048-AC1'],
    );
    mcTestWidgets(
      '''An invalid step keeps Next disabled, and a tap on it shows why''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await theButtonIsDisabled(tester, 'Next');
        await iDontSee(tester, 'Give your list a name.');
        await iTap(tester, 'Next');
        await iAmOnStep(tester, 1);
        await theErrorShowsUnderTheField(
          tester,
          'Give your list a name.',
          'Name',
        );
        await iEnterAsTheName(tester, 'Amber reads');
        await iDontSee(tester, 'Give your list a name.');
        await iTap(tester, 'Next');
        await iAmOnStep(tester, 2);
        await theButtonIsDisabled(tester, 'Next');
        await iDontSee(tester, 'Pick at least one comic.');
        await iTap(tester, 'Next');
        await iAmOnStep(tester, 2);
        await theComicsErrorReads(tester, 'Pick at least one comic.');
        await theBackendReceivedRequestsFor(tester, 0, 'POST /v1/me/lists');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''The details follow the backend\'s rules (\'   \', \'\', \'Give your list a name.\', \'Name\')''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, '   ');
        await iEnterAsTheDescription(tester, '');
        await theErrorShowsUnderTheField(
          tester,
          'Give your list a name.',
          'Name',
        );
        await theButtonIsDisabled(tester, 'Next');
      },
      tags: ['T-0048-AC1'],
    );
    mcTestWidgets(
      '''The details follow the backend\'s rules (\'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa\', \'\', \'Use at most 60 characters.\', \'Name\')''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(
          tester,
          'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',
        );
        await iEnterAsTheDescription(tester, '');
        await theErrorShowsUnderTheField(
          tester,
          'Use at most 60 characters.',
          'Name',
        );
        await theButtonIsDisabled(tester, 'Next');
      },
      tags: ['T-0048-AC1'],
    );
    mcTestWidgets(
      '''The details follow the backend's rules ('Ok', 'ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd', 'Use at most 280 characters.', 'Description (optional)')''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Ok');
        await iEnterAsTheDescription(
          tester,
          'ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Use at most 280 characters.',
          'Description (optional)',
        );
        await theButtonIsDisabled(tester, 'Next');
      },
      tags: ['T-0048-AC1'],
    );
    mcTestWidgets('''Sixty characters, trimmed, are a valid name''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenTheReadingListEditor(tester);
      await iEnterAsTheName(
        tester,
        ' aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa ',
      );
      await iDontSee(tester, 'Use at most 60 characters.');
      await iTap(tester, 'Next');
      await iAmOnStep(tester, 2);
    }, tags: ['T-0048-AC1']);
    mcTestWidgets(
      '''A failed save shows an inline error with Retry, and Retry resends once with nothing lost''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(tester, 'POST /v1/me/lists', 'server_error');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iSearchFor(tester, 'Amber Chr');
        await iPick(tester, 'Amber Chronicles #2');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await iTap(tester, 'Create list');
        await iAmOnStep(tester, 3);
        await theSaveErrorReads(
          tester,
          'The server had a problem. Please try again later.',
        );
        await theEditorHasNotEnded(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/lists');
        await theReadingOrderIs(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #2'],
            ['Amber Chronicles #1'],
          ]),
        );
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theBackendReceivedRequestsFor(tester, 2, 'POST /v1/me/lists');
        await theBackendReceivedWithTheBody(
          tester,
          'POST /v1/me/lists',
          const bdd.DataTable([
            ['key', 'json'],
            ['name', '"Amber reads"'],
            ['description', '""'],
            ['visibility', '"private"'],
            ['comicIds', '[500061, 500060]'],
          ]),
        );
        await theEditorCompletedWithList(tester, 'l-5');
        await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
      },
      tags: ['T-0048-AC2'],
    );
    mcTestWidgets(
      '''A name the backend refuses takes the wizard back to step 1 with the error under the name''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, ' weekend reads ');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await iTap(tester, 'Create list');
        await theBackendAnsweredWith(tester, 'POST /v1/me/lists', 400);
        await iAmOnStep(tester, 1);
        await theErrorShowsUnderTheField(
          tester,
          'You already have a list with this name. Please choose another.',
          'Name',
        );
        await theButtonIsDisabled(tester, 'Next');
        await theEditorHasNotEnded(tester);
        await theAppAnnouncedChangeTo(tester, 0, 'readingLists');
        await iEnterAsTheName(tester, ' weekend reads ');
        await theErrorShowsUnderTheField(
          tester,
          'You already have a list with this name. Please choose another.',
          'Name',
        );
        await iEnterAsTheName(tester, 'Weekend reads, again');
        await iDontSee(
          tester,
          'You already have a list with this name. Please choose another.',
        );
        await iTap(tester, 'Next');
        await thePickedComicsAre(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
          ]),
        );
        await iTap(tester, 'Next');
        await iTap(tester, 'Create list');
        await theBackendReceivedRequestsFor(tester, 2, 'POST /v1/me/lists');
        await theEditorCompletedWithList(tester, 'l-5');
      },
      tags: ['T-0048-AC2'],
    );
    mcTestWidgets(
      '''Lengths count what a reader sees, on both sides: sixty flags are a valid name''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(
          tester,
          '🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪🇩🇪',
        );
        await iDontSee(tester, 'Use at most 60 characters.');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await iTap(tester, 'Create list');
        await theBackendAnsweredWith(tester, 'POST /v1/me/lists', 201);
        await theEditorCompletedWithList(tester, 'l-5');
      },
      tags: ['T-0048-AC1'],
    );
    mcTestWidgets(
      '''Signed out, the editor asks to sign in first and then opens on step 1''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await theAppWasAskedToSignInTime(tester, 1);
        await iDontSee(tester, 'Step 1 of 3');
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me/lists');
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await iSee(tester, 'New reading list');
        await iAmOnStep(tester, 1);
        await theEditorHasNotEnded(tester);
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Signed out, backing out of sign-in closes the editor with no result''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await signingInIsCancelled(tester);
        await theEditorEndedWithoutAList(tester);
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me/lists');
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me/lists/:id');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Search narrows the comics, says when nothing matches, and recovers from a failure''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await theBackendReceived(tester, 'GET /v1/comics?limit=20');
        await iSearchFor(tester, 'zzz');
        await iSee(tester, 'No comic title starts with “zzz”.');
        await theBackendReceived(
          tester,
          'GET /v1/comics?titleStartsWith=zzz&limit=20',
        );
        await theBackendFailsWith(tester, 'GET /v1/comics', 'server_error');
        await iSearchFor(tester, 'Amber');
        await iSee(tester, 'The comics could not be loaded');
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await iSee(tester, 'Amber Chronicles #1');
      },
      tags: ['T-0048-AC1'],
    );
  });
}
