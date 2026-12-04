// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'help_contact_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class HelpContactL10nEn extends HelpContactL10n {
  HelpContactL10nEn([String locale = 'en']) : super(locale);

  @override
  String get helpContactTitle => 'Contact support';

  @override
  String helpContactStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get helpContactBack => 'Back';

  @override
  String get helpContactNext => 'Next';

  @override
  String get helpContactCreate => 'Send ticket';

  @override
  String get helpContactBlockedHint => 'Fill in the form to continue.';

  @override
  String get helpContactSessionEndedTitle => 'You are no longer signed in as before';

  @override
  String get helpContactSessionEndedMessage => 'The account changed, so nothing more was saved.';

  @override
  String get helpContactSaving => 'Saving the ticket';

  @override
  String get helpContactSubjectLabel => 'Subject';

  @override
  String get helpContactSubjectRequired => 'Enter a subject.';

  @override
  String helpContactSubjectTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get helpContactSubjectRefused => 'This subject was not accepted.';

  @override
  String get helpContactMessageLabel => 'Message';

  @override
  String get helpContactMessageRequired => 'Enter a message.';

  @override
  String helpContactMessageTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get helpContactMessageRefused => 'This message was not accepted.';
}

/// The translations for English (`en_XA`).
class HelpContactL10nEnXa extends HelpContactL10nEn {
  HelpContactL10nEnXa(): super('en_XA');

  @override
  String get helpContactTitle => '[Çóñţàçţ šúþþóŕţ ~~~~~~]';

  @override
  String helpContactStep(int step, int total) {
    return '[Šţéþ $step óf $total ~~~~~~~~~]';
  }

  @override
  String get helpContactBack => '[Bàçķ ~~]';

  @override
  String get helpContactNext => '[Ñéẋţ ~~]';

  @override
  String get helpContactCreate => '[Šéñð ţíçķéţ ~~~~~]';

  @override
  String get helpContactBlockedHint => '[Fíļļ íñ ţĥé fóŕɱ ţó çóñţíñúé. ~~~~~~~~~~~~]';

  @override
  String get helpContactSessionEndedTitle => '[Ýóú àŕé ñó ļóñĝéŕ šíĝñéð íñ àš ƀéfóŕé ~~~~~~~~~~~~~~~]';

  @override
  String get helpContactSessionEndedMessage => '[Ţĥé àççóúñţ çĥàñĝéð, šó ñóţĥíñĝ ɱóŕé ŵàš šàṽéð. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get helpContactSaving => '[Šàṽíñĝ ţĥé ţíçķéţ ~~~~~~~]';

  @override
  String get helpContactSubjectLabel => '[Šúƀĵéçţ ~~~]';

  @override
  String get helpContactSubjectRequired => '[Éñţéŕ à šúƀĵéçţ. ~~~~~~~]';

  @override
  String helpContactSubjectTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get helpContactSubjectRefused => '[Ţĥíš šúƀĵéçţ ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~]';

  @override
  String get helpContactMessageLabel => '[Méššàĝé ~~~]';

  @override
  String get helpContactMessageRequired => '[Éñţéŕ à ɱéššàĝé. ~~~~~~~]';

  @override
  String helpContactMessageTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get helpContactMessageRefused => '[Ţĥíš ɱéššàĝé ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~]';
}
