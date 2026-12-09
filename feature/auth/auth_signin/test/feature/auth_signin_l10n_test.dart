// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/i_see_the_texts.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_enter_in_the_field.dart';
import './step/i_open_the_signin_form.dart';
import './step/i_open_the_signin_form_for.dart';
import './step/i_open_the_signin_form_with_the_demo_accounts.dart';
import './step/i_submit_the_form.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_submit_button_reads.dart';

void main() {
  group('''The sign-in form speaks the reader's language''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''In German the form, its errors and its helpers are German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSigninFormWithTheDemoAccounts(tester);
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Anmelden'],
            ['Nutze dein Mini-Client-Konto.'],
            ['E-Mail'],
            ['Passwort'],
            ['Demokonto verwenden'],
            ['Füllt das Formular mit einem Testkonto aus.'],
            ['Rhea Reader (reader@mini-client.test)'],
            ['Jetzt nicht'],
          ]),
        );
        await iSubmitTheForm(tester);
        await theErrorShowsUnderTheField(
          tester,
          'Gib deine E-Mail-Adresse ein.',
          'E-Mail',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Gib dein Passwort ein.',
          'Passwort',
        );
        await iEnterInTheField(tester, 'reader', 'E-Mail');
        await theErrorShowsUnderTheField(
          tester,
          'Gib eine gültige E-Mail-Adresse ein.',
          'E-Mail',
        );
        await iEnterInTheField(tester, 'reader@mini-client.test', 'E-Mail');
        await iEnterInTheField(tester, 'not-it', 'Passwort');
        await iSubmitTheForm(tester);
        await iSee(tester, 'E-Mail oder Passwort ist falsch.');
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In German a failing backend is German, with a German retry''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await theBackendFailsWith(
          tester,
          'POST /v1/auth/sign-in',
          'server_error',
        );
        await iOpenTheSigninForm(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', 'E-Mail');
        await iEnterInTheField(tester, 'marvelous', 'Passwort');
        await iSubmitTheForm(tester);
        await iSee(
          tester,
          'Anmeldung nicht möglich. Auf dem Server ist ein Fehler aufgetreten. Bitte versuche es später erneut.',
        );
        await theSubmitButtonReads(tester, 'Erneut versuchen');
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In German the reason line is German ('favourites', 'Melde dich an, um deine Favoriten zu behalten.')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSigninFormFor(tester, 'favourites');
        await iSee(tester, 'Melde dich an, um deine Favoriten zu behalten.');
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In German the reason line is German ('readingLists', 'Melde dich an, um deine Leselisten zu speichern.')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSigninFormFor(tester, 'readingLists');
        await iSee(tester, 'Melde dich an, um deine Leselisten zu speichern.');
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In German the reason line is German ('cart', 'Melde dich an, um deinen Warenkorb zu nutzen.')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSigninFormFor(tester, 'cart');
        await iSee(tester, 'Melde dich an, um deinen Warenkorb zu nutzen.');
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In German the reason line is German ('triviaResults', 'Melde dich an, um deine Quizergebnisse zu behalten.')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSigninFormFor(tester, 'triviaResults');
        await iSee(
          tester,
          'Melde dich an, um deine Quizergebnisse zu behalten.',
        );
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In German the reason line is German ('appearanceSync', 'Melde dich an, um dein Erscheinungsbild auf allen Geräten zu synchronisieren.')''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheSigninFormFor(tester, 'appearanceSync');
        await iSee(
          tester,
          'Melde dich an, um dein Erscheinungsbild auf allen Geräten zu synchronisieren.',
        );
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows at <scale>x (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iOpenTheSigninFormWithTheDemoAccounts(tester);
        await nothingOverflows(tester);
        await iSubmitTheForm(tester);
        await theErrorShowsUnderTheField(
          tester,
          '[Éñţéŕ ýóúŕ éɱàíļ àððŕéšš. ~~~~~~~~~~]',
          '[Éɱàíļ ~~]',
        );
        await nothingOverflows(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', '[Éɱàíļ ~~]');
        await iEnterInTheField(tester, 'not-it', '[Þàššŵóŕð ~~~]');
        await iSubmitTheForm(tester);
        await iSee(tester, '[Ţĥé éɱàíļ óŕ þàššŵóŕð íš ŵŕóñĝ. ~~~~~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows at <scale>x (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenTheSigninFormWithTheDemoAccounts(tester);
        await nothingOverflows(tester);
        await iSubmitTheForm(tester);
        await theErrorShowsUnderTheField(
          tester,
          '[Éñţéŕ ýóúŕ éɱàíļ àððŕéšš. ~~~~~~~~~~]',
          '[Éɱàíļ ~~]',
        );
        await nothingOverflows(tester);
        await iEnterInTheField(tester, 'reader@mini-client.test', '[Éɱàíļ ~~]');
        await iEnterInTheField(tester, 'not-it', '[Þàššŵóŕð ~~~]');
        await iSubmitTheForm(tester);
        await iSee(tester, '[Ţĥé éɱàíļ óŕ þàššŵóŕð íš ŵŕóñĝ. ~~~~~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale a failing backend fits at <scale>x (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await theBackendFailsWith(
          tester,
          'POST /v1/auth/sign-in',
          'server_error',
        );
        await iOpenTheSigninFormFor(tester, 'appearanceSync');
        await iEnterInTheField(tester, 'reader@mini-client.test', '[Éɱàíļ ~~]');
        await iEnterInTheField(tester, 'marvelous', '[Þàššŵóŕð ~~~]');
        await iSubmitTheForm(tester);
        await iSee(
          tester,
          '[Çóúļð ñóţ šíĝñ íñ. [Ţĥé šéŕvéŕ ĥàð à þŕóþļéɱ. Þļéàšé ţŕý àĝàíñ ļàţéŕ. ~~~~~~~~~~~~~~~~~~] ~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale a failing backend fits at <scale>x (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await theBackendFailsWith(
          tester,
          'POST /v1/auth/sign-in',
          'server_error',
        );
        await iOpenTheSigninFormFor(tester, 'appearanceSync');
        await iEnterInTheField(tester, 'reader@mini-client.test', '[Éɱàíļ ~~]');
        await iEnterInTheField(tester, 'marvelous', '[Þàššŵóŕð ~~~]');
        await iSubmitTheForm(tester);
        await iSee(
          tester,
          '[Çóúļð ñóţ šíĝñ íñ. [Ţĥé šéŕvéŕ ĥàð à þŕóþļéɱ. Þļéàšé ţŕý àĝàíñ ļàţéŕ. ~~~~~~~~~~~~~~~~~~] ~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0066-AC1', 'l10n'],
    );
  });
}
