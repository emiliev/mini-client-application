// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_filter_picker_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsFilterPickerL10nEn extends ComicsFilterPickerL10n {
  ComicsFilterPickerL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsFilterPickerTitle => 'Filter comics';

  @override
  String comicsFilterPickerStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get comicsFilterPickerBack => 'Back';

  @override
  String get comicsFilterPickerNext => 'Next';

  @override
  String get comicsFilterPickerCreate => 'Send filter';

  @override
  String get comicsFilterPickerBlockedHint => 'Fill in the form to continue.';

  @override
  String get comicsFilterPickerSessionEndedTitle => 'You are no longer signed in as before';

  @override
  String get comicsFilterPickerSessionEndedMessage => 'The account changed, so nothing more was saved.';

  @override
  String get comicsFilterPickerSaving => 'Saving the filter';

  @override
  String get comicsFilterPickerNameLabel => 'Filter name';

  @override
  String get comicsFilterPickerNameRequired => 'Enter a filter name.';

  @override
  String comicsFilterPickerNameTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get comicsFilterPickerNameRefused => 'This filter name was not accepted.';

  @override
  String get comicsFilterPickerFormatLabel => 'Format';

  @override
  String get comicsFilterPickerFormatRequired => 'Enter a format.';

  @override
  String comicsFilterPickerFormatTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get comicsFilterPickerFormatRefused => 'This format was not accepted.';
}

/// The translations for English (`en_XA`).
class ComicsFilterPickerL10nEnXa extends ComicsFilterPickerL10nEn {
  ComicsFilterPickerL10nEnXa(): super('en_XA');

  @override
  String get comicsFilterPickerTitle => '[Fíļţéŕ çóɱíçš ~~~~~~]';

  @override
  String comicsFilterPickerStep(int step, int total) {
    return '[Šţéþ $step óf $total ~~~~~~~~~]';
  }

  @override
  String get comicsFilterPickerBack => '[Bàçķ ~~]';

  @override
  String get comicsFilterPickerNext => '[Ñéẋţ ~~]';

  @override
  String get comicsFilterPickerCreate => '[Šéñð fíļţéŕ ~~~~~]';

  @override
  String get comicsFilterPickerBlockedHint => '[Fíļļ íñ ţĥé fóŕɱ ţó çóñţíñúé. ~~~~~~~~~~~~]';

  @override
  String get comicsFilterPickerSessionEndedTitle => '[Ýóú àŕé ñó ļóñĝéŕ šíĝñéð íñ àš ƀéfóŕé ~~~~~~~~~~~~~~~]';

  @override
  String get comicsFilterPickerSessionEndedMessage => '[Ţĥé àççóúñţ çĥàñĝéð, šó ñóţĥíñĝ ɱóŕé ŵàš šàṽéð. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get comicsFilterPickerSaving => '[Šàṽíñĝ ţĥé fíļţéŕ ~~~~~~~]';

  @override
  String get comicsFilterPickerNameLabel => '[Fíļţéŕ ñàɱé ~~~~~]';

  @override
  String get comicsFilterPickerNameRequired => '[Éñţéŕ à fíļţéŕ ñàɱé. ~~~~~~~~]';

  @override
  String comicsFilterPickerNameTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get comicsFilterPickerNameRefused => '[Ţĥíš fíļţéŕ ñàɱé ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~~~]';

  @override
  String get comicsFilterPickerFormatLabel => '[Fóŕɱàţ ~~~]';

  @override
  String get comicsFilterPickerFormatRequired => '[Éñţéŕ à fóŕɱàţ. ~~~~~~]';

  @override
  String comicsFilterPickerFormatTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get comicsFilterPickerFormatRefused => '[Ţĥíš fóŕɱàţ ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~]';
}
