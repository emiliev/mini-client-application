// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/the_button_is_disabled.dart';
import 'package:mc_test_steps/assertions/the_session_belongs_to.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_a_token_of.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_body.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/signs_in_just_before_the_app_sends.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/has_reading_lists.dart';
import './step/i_am_on_step.dart';
import './step/i_enter_as_the_description.dart';
import './step/i_enter_as_the_name.dart';
import './step/i_move_up.dart';
import './step/i_open_the_reading_list_editor.dart';
import './step/i_open_the_reading_list_editor_for.dart';
import './step/i_pick.dart';
import './step/i_search_for.dart';
import './step/list_of_holds_the_comics.dart';
import './step/list_of_is_named.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_description_field_shows.dart';
import './step/the_editor_completed_with_list.dart';
import './step/the_editor_ended_without_a_list.dart';
import './step/the_editor_has_not_ended.dart';
import './step/the_editor_is_back_on_its_first_page.dart';
import './step/the_editor_shows_that_it_is_saving.dart';
import './step/the_name_field_shows.dart';
import './step/the_picked_comics_are.dart';
import './step/the_reading_order_is.dart';
import './step/the_save_error_reads.dart';
import './step/the_session_ends_elsewhere.dart';
import './step/the_visibility_is.dart';

void main() {
  group('''The editor stays consistent while requests are in flight''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.default');
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'library.default');
      await iAmSignedInAs(tester, 'reader@mini-client.test');
    }

    mcTestWidgets('''A double Create sends one POST and completes once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingListEditor(tester);
      await iEnterAsTheName(tester, 'Amber reads');
      await iTap(tester, 'Next');
      await iPick(tester, 'Amber Chronicles #1');
      await iTap(tester, 'Next');
      await iTapTwiceInQuickSuccession(tester, 'Create list');
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/lists');
      await theEditorCompletedWithList(tester, 'l-5');
      await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
    }, tags: ['T-0048-AC6']);
    mcTestWidgets('''A double Save sends each changed part once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheReadingListEditorFor(tester, 'l-1');
      await iEnterAsTheName(tester, 'Spider-Verse Basics');
      await iTap(tester, 'Next');
      await iTap(tester, 'Next');
      await iMoveUp(tester, 'Amber Legacy #1');
      await iTapTwiceInQuickSuccession(tester, 'Save changes');
      await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'PUT /v1/me/lists/l-1/items',
      );
      await theEditorCompletedWithList(tester, 'l-1');
    }, tags: ['T-0048-AC6']);
    mcTestWidgets(
      '''While the save runs the buttons are off, going back is refused and nothing is lost''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iPick(tester, 'Amber Chronicles #2');
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/lists');
        await iTap(tester, 'Create list');
        await theAppSends(tester, 'POST /v1/me/lists');
        await theEditorShowsThatItIsSaving(tester);
        await theButtonIsDisabled(tester, 'Create list');
        await theButtonIsDisabled(tester, 'Back');
        await iSwipeBack(tester);
        await iAmOnStep(tester, 3);
        await iMoveUp(tester, 'Amber Chronicles #2');
        await theReadingOrderIs(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Chronicles #2'],
          ]),
        );
        await theBackendReleases(tester, 'POST /v1/me/lists');
        await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/lists');
        await theEditorCompletedWithList(tester, 'l-5');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Going back by the button and by the swipe keeps every step's values''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iEnterAsTheDescription(tester, 'Where Amber begins.');
        await iTap(tester, 'Public');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iPick(tester, 'Amber Chronicles #2');
        await iTap(tester, 'Next');
        await iMoveUp(tester, 'Amber Chronicles #2');
        await iSwipeBack(tester);
        await iAmOnStep(tester, 2);
        await thePickedComicsAre(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #2'],
            ['Amber Chronicles #1'],
          ]),
        );
        await iTap(tester, 'Back');
        await iAmOnStep(tester, 1);
        await theNameFieldShows(tester, 'Amber reads');
        await theDescriptionFieldShows(tester, 'Where Amber begins.');
        await theVisibilityIs(tester, 'Public');
        await iTap(tester, 'Next');
        await iTap(tester, 'Next');
        await theReadingOrderIs(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #2'],
            ['Amber Chronicles #1'],
          ]),
        );
        await iTap(tester, 'Create list');
        await theBackendReceivedWithTheBody(
          tester,
          'POST /v1/me/lists',
          const bdd.DataTable([
            ['key', 'json'],
            ['name', '"Amber reads"'],
            ['description', '"Where Amber begins."'],
            ['visibility', '"public"'],
            ['comicIds', '[500061, 500060]'],
          ]),
        );
        await theEditorCompletedWithList(tester, 'l-5');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Going back while a search is held, its late answer changes nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await theBackendHolds(
          tester,
          'GET /v1/comics?titleStartsWith=Amber Fr',
        );
        await iSearchFor(tester, 'Amber Fr');
        await theAppSends(tester, 'GET /v1/comics?titleStartsWith=Amber Fr');
        await iTap(tester, 'Back');
        await iAmOnStep(tester, 1);
        await theBackendReleases(
          tester,
          'GET /v1/comics?titleStartsWith=Amber Fr',
        );
        await iTap(tester, 'Next');
        await iAmOnStep(tester, 2);
        await thePickedComicsAre(
          tester,
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
          ]),
        );
        await iSee(tester, 'Amber Chronicles #2');
        await iDontSee(tester, 'Amber Frontier #1');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Another user signing in during the save gets nothing written, and the list is not handed out''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/lists');
        await iTap(tester, 'Create list');
        await theAppSends(tester, 'POST /v1/me/lists');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theBackendReleases(tester, 'POST /v1/me/lists');
        await iSee(tester, 'You are no longer signed in as before');
        await theEditorHasNotEnded(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/me/lists');
        await theBackendReceivedWithATokenOf(
          tester,
          'POST /v1/me/lists',
          'reader@mini-client.test',
        );
        await hasReadingLists(tester, 'collector@mini-client.test', 1);
        await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
        await iTap(tester, 'Close');
        await theEditorEndedWithoutAList(tester);
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''A sign-out during the save writes nothing more and hands out no list''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await theBackendHolds(tester, 'POST /v1/me/lists');
        await iTap(tester, 'Create list');
        await theAppSends(tester, 'POST /v1/me/lists');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(tester, 'POST /v1/me/lists');
        await iSee(tester, 'You are no longer signed in as before');
        await theEditorIsBackOnItsFirstPage(tester);
        await theEditorHasNotEnded(tester);
        await iTap(tester, 'Close');
        await theEditorEndedWithoutAList(tester);
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''A sign-out before Finish ends the editing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await theSessionEndsElsewhere(tester);
        await iSee(tester, 'You are no longer signed in as before');
        await iDontSee(tester, 'Create list');
        await theBackendReceivedRequestsFor(tester, 0, 'POST /v1/me/lists');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Another user signing in between the two writes of an edit stops the second''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iEnterAsTheName(tester, 'Spider-Verse Basics');
        await iTap(tester, 'Next');
        await iTap(tester, 'Next');
        await iMoveUp(tester, 'Amber Legacy #1');
        await theBackendHolds(tester, 'PUT /v1/me/lists/l-1');
        await iTap(tester, 'Save changes');
        await theAppSends(tester, 'PUT /v1/me/lists/l-1');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theBackendReleases(tester, 'PUT /v1/me/lists/l-1');
        await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
        await theBackendReceivedWithATokenOf(
          tester,
          'PUT /v1/me/lists/l-1',
          'reader@mini-client.test',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/lists/:id/items',
        );
        await iSee(tester, 'You are no longer signed in as before');
        await listOfHoldsTheComics(
          tester,
          'l-1',
          'reader@mini-client.test',
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Frontier #1'],
            ['Amber Legacy #1'],
          ]),
        );
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''Another user signing in right before the POST is sent writes nothing for them''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Next');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'POST /v1/me/lists',
        );
        await iTap(tester, 'Create list');
        await theAppFinishesWritingToStorage(tester);
        await theBackendReceivedRequestsFor(tester, 0, 'POST /v1/me/lists');
        await theSessionBelongsTo(tester, 'collector@mini-client.test');
        await iSee(tester, 'You are no longer signed in as before');
        await theEditorHasNotEnded(tester);
        await hasReadingLists(tester, 'collector@mini-client.test', 1);
        await hasReadingLists(tester, 'reader@mini-client.test', 3);
        await theAppAnnouncedChangeTo(tester, 0, 'readingLists');
        await iTap(tester, 'Close');
        await theEditorEndedWithoutAList(tester);
      },
      tags: ['T-0050-AC2'],
    );
    mcTestWidgets(
      '''Another user signing in right before the second write of an edit sends it for no one''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iEnterAsTheName(tester, 'Spider-Verse Basics');
        await iTap(tester, 'Next');
        await iTap(tester, 'Next');
        await iMoveUp(tester, 'Amber Legacy #1');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'PUT /v1/me/lists/l-1/items',
        );
        await iTap(tester, 'Save changes');
        await theAppFinishesWritingToStorage(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'PUT /v1/me/lists/l-1');
        await theSessionBelongsTo(tester, 'collector@mini-client.test');
        await theBackendReceivedWithATokenOf(
          tester,
          'PUT /v1/me/lists/l-1',
          'reader@mini-client.test',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/lists/:id/items',
        );
        await iSee(tester, 'You are no longer signed in as before');
        await listOfHoldsTheComics(
          tester,
          'l-1',
          'reader@mini-client.test',
          const bdd.DataTable([
            ['title'],
            ['Amber Chronicles #1'],
            ['Amber Frontier #1'],
            ['Amber Legacy #1'],
          ]),
        );
      },
      tags: ['T-0050-AC2'],
    );
    mcTestWidgets(
      '''Another user signing in right before the first write of an edit sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iEnterAsTheName(tester, 'Spider-Verse Basics');
        await iTap(tester, 'Next');
        await iTap(tester, 'Next');
        await iMoveUp(tester, 'Amber Legacy #1');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'PUT /v1/me/lists/l-1',
        );
        await iTap(tester, 'Save changes');
        await theAppFinishesWritingToStorage(tester);
        await theBackendReceivedRequestsFor(tester, 0, 'PUT /v1/me/lists/l-1');
        await theSessionBelongsTo(tester, 'collector@mini-client.test');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/lists/:id/items',
        );
        await iSee(tester, 'You are no longer signed in as before');
        await theAppAnnouncedChangeTo(tester, 0, 'readingLists');
      },
      tags: ['T-0050-AC2'],
    );
    mcTestWidgets(
      '''A session change while the list loads shows no list of the old session''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'GET /v1/me/lists/l-1');
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await theAppSends(tester, 'GET /v1/me/lists/l-1');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theBackendReleases(tester, 'GET /v1/me/lists/l-1');
        await iSee(tester, 'You are no longer signed in as before');
        await iDontSee(tester, 'Spider-Verse Starter');
        await iDontSee(tester, 'Step 1 of 3');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''A slow search that answers after a newer one changes nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, 'Amber reads');
        await iTap(tester, 'Next');
        await theBackendHolds(
          tester,
          'GET /v1/comics?titleStartsWith=Amber Ch',
        );
        await iSearchFor(tester, 'Amber Ch');
        await theAppSends(tester, 'GET /v1/comics?titleStartsWith=Amber Ch');
        await iSearchFor(tester, 'Amber Fr');
        await iSee(tester, 'Amber Frontier #1');
        await theBackendReleases(
          tester,
          'GET /v1/comics?titleStartsWith=Amber Ch',
        );
        await iSee(tester, 'Amber Frontier #1');
        await iDontSee(tester, 'Amber Chronicles #3');
      },
      tags: ['T-0048-AC6'],
    );
    mcTestWidgets(
      '''A half-saved edit is announced: the details saved, the comics failed''',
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
        await listOfIsNamed(
          tester,
          'l-1',
          'reader@mini-client.test',
          'Spider-Verse Basics',
        );
        await theAppAnnouncedChangeTo(tester, 1, 'readingLists');
        await theEditorHasNotEnded(tester);
      },
      tags: ['T-0048-AC6'],
    );
  });
}
