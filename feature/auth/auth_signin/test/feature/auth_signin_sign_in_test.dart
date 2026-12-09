// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/i_see_the_texts.dart';
import 'package:mc_test_steps/assertions/the_button_is_disabled.dart';
import 'package:mc_test_steps/assertions/the_session_belongs_to.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_body.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_enter_in_the_field.dart';
import './step/i_let_the_signin_request_through.dart';
import './step/i_open_the_signin_form.dart';
import './step/i_open_the_signin_form_for.dart';
import './step/i_open_the_signin_form_with_the_demo_accounts.dart';
import './step/i_submit_the_form.dart';
import './step/i_submit_the_form_twice_in_quick_succession.dart';
import './step/nobody_is_signed_in.dart';
import './step/the_app_asks_who_is_signed_in_and_is_answered.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_field_holds.dart';
import './step/the_signin_completed_with.dart';
import './step/the_signin_has_not_completed.dart';
import './step/the_submit_button_reads.dart';

void main() {
  group('''Sign in''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''A fixture user's credentials sign them in''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSigninForm(tester);
      await iSee(tester, 'Use your Mini Client account.');
      await nobodyIsSignedIn(tester);
      await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
      await iEnterInTheField(tester, 'marvelous', 'Password');
      await iSubmitTheForm(tester);
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/auth/sign-in');
      await theBackendReceivedWithTheBody(
        tester,
        'POST /v1/auth/sign-in',
        const bdd.DataTable([
          ['key', 'json'],
          ['email', '"reader@mini-client.test"'],
          ['password', '"marvelous"'],
        ]),
      );
      await theBackendAnsweredWith(tester, 'POST /v1/auth/sign-in', 200);
      await theSessionBelongsTo(tester, 'reader@mini-client.test');
      await theSigninCompletedWith(tester, 'signedIn');
    }, tags: ['T-0066-AC1', 'smoke']);
    mcTestWidgets('''The email is sent trimmed and matches in any case''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSigninForm(tester);
      await iEnterInTheField(tester, '  COLLECTOR@mini-client.test ', 'Email');
      await iEnterInTheField(tester, 'vault-7', 'Password');
      await iSubmitTheForm(tester);
      await theBackendReceivedWithTheBody(
        tester,
        'POST /v1/auth/sign-in',
        const bdd.DataTable([
          ['key', 'json'],
          ['email', '"COLLECTOR@mini-client.test"'],
          ['password', '"vault-7"'],
        ]),
      );
      await theSessionBelongsTo(tester, 'collector@mini-client.test');
      await theSigninCompletedWith(tester, 'signedIn');
    }, tags: ['T-0066-AC1']);
    mcTestWidgets(
      '''Wrong credentials show a typed error on the form and sign nobody in ('reader@mini-client.test', 'not-it')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
        await iEnterInTheField(tester, 'not-it', 'Password');
        await iSubmitTheForm(tester);
        await theBackendAnsweredWith(tester, 'POST /v1/auth/sign-in', 401);
        await iSee(tester, 'The email or password is wrong.');
        await theSubmitButtonReads(tester, 'Sign in');
        await nobodyIsSignedIn(tester);
        await theSigninHasNotCompleted(tester);
        await theFieldHolds(tester, 'Email', 'reader@mini-client.test');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''Wrong credentials show a typed error on the form and sign nobody in ('stranger@mini-client.test', 'marvelous')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'stranger@mini-client.test', 'Email');
        await iEnterInTheField(tester, 'marvelous', 'Password');
        await iSubmitTheForm(tester);
        await theBackendAnsweredWith(tester, 'POST /v1/auth/sign-in', 401);
        await iSee(tester, 'The email or password is wrong.');
        await theSubmitButtonReads(tester, 'Sign in');
        await nobodyIsSignedIn(tester);
        await theSigninHasNotCompleted(tester);
        await theFieldHolds(tester, 'Email', 'stranger@mini-client.test');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''After wrong credentials, correcting the password signs in''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
        await iEnterInTheField(tester, 'not-it', 'Password');
        await iSubmitTheForm(tester);
        await iSee(tester, 'The email or password is wrong.');
        await iEnterInTheField(tester, 'marvelous', 'Password');
        await iDontSee(tester, 'The email or password is wrong.');
        await iSubmitTheForm(tester);
        await theSessionBelongsTo(tester, 'reader@mini-client.test');
        await theSigninCompletedWith(tester, 'signedIn');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''A server error shows an error with a retry, and the retry signs in''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendFailsWith(
          tester,
          'POST /v1/auth/sign-in',
          'server_error',
        );
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
        await iEnterInTheField(tester, 'marvelous', 'Password');
        await iSubmitTheForm(tester);
        await iSee(
          tester,
          'Could not sign in. The server had a problem. Please try again later.',
        );
        await theSubmitButtonReads(tester, 'Try again');
        await nobodyIsSignedIn(tester);
        await theSigninHasNotCompleted(tester);
        await theBackendRecovers(tester);
        await iSubmitTheForm(tester);
        await theSessionBelongsTo(tester, 'reader@mini-client.test');
        await theSigninCompletedWith(tester, 'signedIn');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''With the identity service down (the scenario), the form says so and signs nobody in''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'identity.server_error');
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
        await iEnterInTheField(tester, 'marvelous', 'Password');
        await iSubmitTheForm(tester);
        await theBackendAnsweredWith(tester, 'POST /v1/auth/sign-in', 500);
        await iSee(
          tester,
          'Could not sign in. The server had a problem. Please try again later.',
        );
        await theSubmitButtonReads(tester, 'Try again');
        await nobodyIsSignedIn(tester);
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''A sign-in that hands out an expired access token is a normal sign-in, refreshed on first use''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'identity.expired_token');
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
        await iEnterInTheField(tester, 'marvelous', 'Password');
        await iSubmitTheForm(tester);
        await theSessionBelongsTo(tester, 'reader@mini-client.test');
        await theSigninCompletedWith(tester, 'signedIn');
        await theAppAsksWhoIsSignedInAndIsAnswered(tester, 200);
        await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/auth/refresh');
        await theSessionBelongsTo(tester, 'reader@mini-client.test');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets('''A double tap on Submit sends exactly one request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theBackendHolds(tester, 'POST /v1/auth/sign-in');
      await iOpenTheSigninForm(tester);
      await iEnterInTheField(tester, 'reader@mini-client.test', 'Email');
      await iEnterInTheField(tester, 'marvelous', 'Password');
      await iSubmitTheFormTwiceInQuickSuccession(tester);
      await theButtonIsDisabled(tester, 'Signing in');
      await theButtonIsDisabled(tester, 'Not now');
      await iLetTheSigninRequestThrough(tester);
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/auth/sign-in');
      await theSigninCompletedWith(tester, 'signedIn');
      await theSessionBelongsTo(tester, 'reader@mini-client.test');
    }, tags: ['T-0066-AC1']);
    mcTestWidgets(
      '''Submitting an empty form asks for both fields and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninForm(tester);
        await iSubmitTheForm(tester);
        await theErrorShowsUnderTheField(
          tester,
          'Enter your email address.',
          'Email',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Enter your password.',
          'Password',
        );
        await theBackendReceivedRequestsFor(tester, 0, 'POST /v1/auth/sign-in');
        await theSigninHasNotCompleted(tester);
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''Something that is not an email address is refused before any request''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader', 'Email');
        await iEnterInTheField(tester, 'marvelous', 'Password');
        await iSubmitTheForm(tester);
        await theErrorShowsUnderTheField(
          tester,
          'Enter a valid email address.',
          'Email',
        );
        await theBackendReceivedRequestsFor(tester, 0, 'POST /v1/auth/sign-in');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets('''A demo account fills the form and signs in''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSigninFormWithTheDemoAccounts(tester);
      await iSeeTheTexts(
        tester,
        const bdd.DataTable([
          ['text'],
          ['Use a demo account'],
          ['Fills in the form with a test account.'],
          ['Rhea Reader (reader@mini-client.test)'],
          ['Cole Collector (collector@mini-client.test)'],
        ]),
      );
      await iTap(tester, 'Cole Collector (collector@mini-client.test)');
      await theFieldHolds(tester, 'Email', 'collector@mini-client.test');
      await theFieldHolds(tester, 'Password', 'vault-7');
      await nobodyIsSignedIn(tester);
      await iSubmitTheForm(tester);
      await theSessionBelongsTo(tester, 'collector@mini-client.test');
      await theSigninCompletedWith(tester, 'signedIn');
    }, tags: ['T-0066-AC1']);
    mcTestWidgets('''Without demo accounts the helper is not offered''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSigninForm(tester);
      await iDontSee(tester, 'Use a demo account');
    }, tags: ['T-0066-AC1']);
    mcTestWidgets('''Not now completes as cancelled and signs nobody in''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSigninForm(tester);
      await iTap(tester, 'Not now');
      await theSigninCompletedWith(tester, 'cancelled');
      await nobodyIsSignedIn(tester);
      await theBackendReceivedRequestsFor(tester, 0, 'POST /v1/auth/sign-in');
    }, tags: ['T-0066-AC1']);
    mcTestWidgets(
      '''The screen says what the sign-in is for ('favourites', 'Sign in to keep your favourites.')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninFormFor(tester, 'favourites');
        await iSee(tester, 'Sign in to keep your favourites.');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''The screen says what the sign-in is for ('readingLists', 'Sign in to save your reading lists.')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninFormFor(tester, 'readingLists');
        await iSee(tester, 'Sign in to save your reading lists.');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''The screen says what the sign-in is for ('cart', 'Sign in to use your cart.')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninFormFor(tester, 'cart');
        await iSee(tester, 'Sign in to use your cart.');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''The screen says what the sign-in is for ('triviaResults', 'Sign in to keep your trivia results.')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninFormFor(tester, 'triviaResults');
        await iSee(tester, 'Sign in to keep your trivia results.');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''The screen says what the sign-in is for ('appearanceSync', 'Sign in to sync your appearance across devices.')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninFormFor(tester, 'appearanceSync');
        await iSee(tester, 'Sign in to sync your appearance across devices.');
      },
      tags: ['T-0066-AC1'],
    );
    mcTestWidgets(
      '''The screen says what the sign-in is for ('a hostile phrase', 'Use your Mini Client account.')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSigninFormFor(tester, 'a hostile phrase');
        await iSee(tester, 'Use your Mini Client account.');
      },
      tags: ['T-0066-AC1'],
    );
  });
}
