// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/i_see_the_texts.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_enter_as_the_name.dart';
import './step/i_enter_in_the_field.dart';
import './step/i_open_the_reading_list_editor.dart';
import './step/i_open_the_reading_list_editor_for.dart';
import './step/i_pick.dart';
import './step/signing_in_succeeds_as.dart';
import './step/the_comics_error_reads.dart';
import './step/the_editor_ended_without_a_list.dart';
import './step/the_error_shows_under_the_field.dart';
import './step/the_session_ends_elsewhere.dart';

void main() {
  group('''The reading list editor speaks the reader's language''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.default');
      await theBackendServes(tester, 'identity.default');
      await theBackendServes(tester, 'library.default');
    }

    mcTestWidgets(
      '''In German every step, label, message and button is German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Neue Leseliste'],
            ['Schritt 1 von 3'],
            ['Details'],
            ['Gib deiner Liste einen Namen und wähle, wer sie sehen kann.'],
            ['Name'],
            ['Beschreibung (optional)'],
            ['Wer sie sehen kann'],
            ['Privat'],
            ['Öffentlich'],
            ['Zurück'],
            ['Weiter'],
          ]),
        );
        await iTap(tester, 'Weiter');
        await theErrorShowsUnderTheField(
          tester,
          'Gib deiner Liste einen Namen.',
          'Name',
        );
        await iEnterInTheField(tester, 'Amber', 'Name');
        await iEnterInTheField(
          tester,
          'ddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd',
          'Beschreibung (optional)',
        );
        await theErrorShowsUnderTheField(
          tester,
          'Verwende höchstens 280 Zeichen.',
          'Beschreibung (optional)',
        );
        await iEnterInTheField(tester, '', 'Beschreibung (optional)');
        await iTap(tester, 'Weiter');
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Comics auswählen'],
            ['Schritt 2 von 3'],
            ['Noch keine Comics ausgewählt'],
          ]),
        );
        await iTap(tester, 'Weiter');
        await theComicsErrorReads(tester, 'Wähle mindestens einen Comic aus.');
        await iPick(tester, 'Amber Chronicles #1');
        await iSee(tester, '1 Comic ausgewählt');
        await iTap(tester, 'Weiter');
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Reihenfolge und Übersicht'],
            ['Schritt 3 von 3'],
            ['Keine Beschreibung'],
            ['Lesereihenfolge'],
            [
              'Ziehe einen Comic oder nutze die Pfeile, um die Reihenfolge zu ändern.',
            ],
            ['Liste erstellen'],
          ]),
        );
        await theBackendFailsWith(tester, 'POST /v1/me/lists', 'server_error');
        await iTap(tester, 'Liste erstellen');
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Die Liste konnte nicht gespeichert werden'],
            [
              'Auf dem Server ist ein Fehler aufgetreten. Bitte versuche es später erneut.',
            ],
            ['Erneut versuchen'],
          ]),
        );
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German, editing and the states around it are German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iSee(tester, 'Leseliste bearbeiten');
        await iTap(tester, 'Weiter');
        await iSee(tester, '3 Comics ausgewählt');
        await iTap(tester, 'Weiter');
        await iSee(tester, 'Änderungen speichern');
        await theSessionEndsElsewhere(tester);
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Du bist nicht mehr wie zuvor angemeldet'],
            [
              'Das Konto hat sich während der Bearbeitung geändert, daher wurde nichts weiter gespeichert.',
            ],
            ['Schließen'],
          ]),
        );
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German a list that is not the reader's is "not found"''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditorFor(tester, 'l-4');
        await iSeeTheTexts(
          tester,
          const bdd.DataTable([
            ['text'],
            ['Liste nicht gefunden'],
            ['Diese Leseliste gibt es nicht, oder sie gehört dir nicht.'],
          ]),
        );
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows on any step at <scale>x (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await nothingOverflows(tester);
        await iTap(tester, '[Ñéxţ ~~]');
        await iSee(tester, '[Ĝívé ýóúŕ ļíšţ à ñàɱé. ~~~~~~~~~]');
        await nothingOverflows(tester);
        await iEnterInTheField(tester, 'Amber reads', '[Ñàɱé ~~]');
        await iTap(tester, '[Þúƀļíç ~~]');
        await iTap(tester, '[Ñéxţ ~~]');
        await iSee(tester, '[Þíçķ çóɱíçš ~~~~]');
        await iTap(tester, '[Ñéxţ ~~]');
        await theComicsErrorReads(
          tester,
          '[Þíçķ àţ ļéàšţ óñé çóɱíç. ~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
        await iPick(tester, 'Amber Chronicles #1');
        await iPick(tester, 'Amber Chronicles #2');
        await iTap(tester, '[Ñéxţ ~~]');
        await iSee(tester, '[Óŕðéŕ àñð ŕévíéŵ ~~~~~~]');
        await nothingOverflows(tester);
        await theBackendFailsWith(tester, 'POST /v1/me/lists', 'server_error');
        await iTap(tester, '[Çŕéàţé ļíšţ ~~~~]');
        await iSee(tester, '[Ţĥé ļíšţ çóúļð ñóţ ƀé šàvéð ~~~~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows on any step at <scale>x (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await nothingOverflows(tester);
        await iTap(tester, '[Ñéxţ ~~]');
        await iSee(tester, '[Ĝívé ýóúŕ ļíšţ à ñàɱé. ~~~~~~~~~]');
        await nothingOverflows(tester);
        await iEnterInTheField(tester, 'Amber reads', '[Ñàɱé ~~]');
        await iTap(tester, '[Þúƀļíç ~~]');
        await iTap(tester, '[Ñéxţ ~~]');
        await iSee(tester, '[Þíçķ çóɱíçš ~~~~]');
        await iTap(tester, '[Ñéxţ ~~]');
        await theComicsErrorReads(
          tester,
          '[Þíçķ àţ ļéàšţ óñé çóɱíç. ~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
        await iPick(tester, 'Amber Chronicles #1');
        await iPick(tester, 'Amber Chronicles #2');
        await iTap(tester, '[Ñéxţ ~~]');
        await iSee(tester, '[Óŕðéŕ àñð ŕévíéŵ ~~~~~~]');
        await nothingOverflows(tester);
        await theBackendFailsWith(tester, 'POST /v1/me/lists', 'server_error');
        await iTap(tester, '[Çŕéàţé ļíšţ ~~~~]');
        await iSee(tester, '[Ţĥé ļíšţ çóúļð ñóţ ƀé šàvéð ~~~~~~~~~~~]');
        await nothingOverflows(tester);
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale the states outside the wizard fit at <scale>x (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iOpenTheReadingListEditor(tester);
        await nothingOverflows(tester);
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await theSessionEndsElsewhere(tester);
        await nothingOverflows(tester);
        await iTap(tester, '[Çļóšé ~~]');
        await theEditorEndedWithoutAList(tester);
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale the states outside the wizard fit at <scale>x (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iOpenTheReadingListEditor(tester);
        await nothingOverflows(tester);
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await theSessionEndsElsewhere(tester);
        await nothingOverflows(tester);
        await iTap(tester, '[Çļóšé ~~]');
        await theEditorEndedWithoutAList(tester);
      },
      tags: ['T-0048-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''In German the backend's refusal of a name is German, under the name''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditor(tester);
        await iEnterAsTheName(tester, ' weekend reads ');
        await iTap(tester, 'Weiter');
        await iPick(tester, 'Amber Chronicles #1');
        await iTap(tester, 'Weiter');
        await iTap(tester, 'Liste erstellen');
        await theBackendAnsweredWith(tester, 'POST /v1/me/lists', 400);
        await iSee(tester, 'Schritt 1 von 3');
        await theErrorShowsUnderTheField(
          tester,
          'Du hast schon eine Liste mit diesem Namen. Bitte wähle einen anderen.',
          'Name',
        );
      },
      tags: ['T-0050-AC3', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale a list that is not the reader's fits at <scale>x (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditorFor(tester, 'l-4');
        await iSee(tester, '[Ļíšţ ñóţ ƒóúñð ~~~~~~]');
        await iSee(
          tester,
          '[Ţĥíš ŕéàðíñĝ ļíšţ ðóéš ñóţ éxíšţ óŕ íš ñóţ ýóúŕš. ~~~~~~~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0050-AC3', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale a list that is not the reader's fits at <scale>x (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenTheReadingListEditorFor(tester, 'l-4');
        await iSee(tester, '[Ļíšţ ñóţ ƒóúñð ~~~~~~]');
        await iSee(
          tester,
          '[Ţĥíš ŕéàðíñĝ ļíšţ ðóéš ñóţ éxíšţ óŕ íš ñóţ ýóúŕš. ~~~~~~~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0050-AC3', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale a list that could not be loaded fits at <scale>x (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(
          tester,
          'GET /v1/me/lists/l-1',
          'server_error',
        );
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iSee(
          tester,
          '[Ţĥé ŕéàðíñĝ ļíšţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0050-AC3', 'l10n'],
    );
    mcTestWidgets(
      '''In the pseudo-locale a list that could not be loaded fits at <scale>x (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(
          tester,
          'GET /v1/me/lists/l-1',
          'server_error',
        );
        await iOpenTheReadingListEditorFor(tester, 'l-1');
        await iSee(
          tester,
          '[Ţĥé ŕéàðíñĝ ļíšţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0050-AC3', 'l10n'],
    );
  });
}
