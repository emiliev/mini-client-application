// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_builder_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TeamsBuilderL10nEn extends TeamsBuilderL10n {
  TeamsBuilderL10nEn([String locale = 'en']) : super(locale);

  @override
  String get teamsBuilderTitle => 'Build a team';

  @override
  String teamsBuilderStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get teamsBuilderBack => 'Back';

  @override
  String get teamsBuilderNext => 'Next';

  @override
  String get teamsBuilderCreate => 'Send team';

  @override
  String get teamsBuilderBlockedHint => 'Fill in the form to continue.';

  @override
  String get teamsBuilderSessionEndedTitle => 'You are no longer signed in as before';

  @override
  String get teamsBuilderSessionEndedMessage => 'The account changed, so nothing more was saved.';

  @override
  String get teamsBuilderSaving => 'Saving the team';

  @override
  String get teamsBuilderNameLabel => 'Team name';

  @override
  String get teamsBuilderNameRequired => 'Enter a team name.';

  @override
  String teamsBuilderNameTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get teamsBuilderNameRefused => 'This team name was not accepted.';

  @override
  String get teamsBuilderMottoLabel => 'Motto';

  @override
  String get teamsBuilderMottoRequired => 'Enter a motto.';

  @override
  String teamsBuilderMottoTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get teamsBuilderMottoRefused => 'This motto was not accepted.';
}

/// The translations for English (`en_XA`).
class TeamsBuilderL10nEnXa extends TeamsBuilderL10nEn {
  TeamsBuilderL10nEnXa(): super('en_XA');

  @override
  String get teamsBuilderTitle => '[Búíļð à ţéàɱ ~~~~~]';

  @override
  String teamsBuilderStep(int step, int total) {
    return '[Šţéþ $step óf $total ~~~~~~~~~]';
  }

  @override
  String get teamsBuilderBack => '[Bàçķ ~~]';

  @override
  String get teamsBuilderNext => '[Ñéẋţ ~~]';

  @override
  String get teamsBuilderCreate => '[Šéñð ţéàɱ ~~~~]';

  @override
  String get teamsBuilderBlockedHint => '[Fíļļ íñ ţĥé fóŕɱ ţó çóñţíñúé. ~~~~~~~~~~~~]';

  @override
  String get teamsBuilderSessionEndedTitle => '[Ýóú àŕé ñó ļóñĝéŕ šíĝñéð íñ àš ƀéfóŕé ~~~~~~~~~~~~~~~]';

  @override
  String get teamsBuilderSessionEndedMessage => '[Ţĥé àççóúñţ çĥàñĝéð, šó ñóţĥíñĝ ɱóŕé ŵàš šàṽéð. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get teamsBuilderSaving => '[Šàṽíñĝ ţĥé ţéàɱ ~~~~~~]';

  @override
  String get teamsBuilderNameLabel => '[Ţéàɱ ñàɱé ~~~~]';

  @override
  String get teamsBuilderNameRequired => '[Éñţéŕ à ţéàɱ ñàɱé. ~~~~~~~~]';

  @override
  String teamsBuilderNameTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get teamsBuilderNameRefused => '[Ţĥíš ţéàɱ ñàɱé ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~~]';

  @override
  String get teamsBuilderMottoLabel => '[Móţţó ~~]';

  @override
  String get teamsBuilderMottoRequired => '[Éñţéŕ à ɱóţţó. ~~~~~~]';

  @override
  String teamsBuilderMottoTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get teamsBuilderMottoRefused => '[Ţĥíš ɱóţţó ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~]';
}
