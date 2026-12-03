// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'reading_list_editor_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ReadingListEditorL10nEn extends ReadingListEditorL10n {
  ReadingListEditorL10nEn([String locale = 'en']) : super(locale);

  @override
  String get readingListEditorTitle => 'Reading list';

  @override
  String get readingListEditorNewTitle => 'New reading list';

  @override
  String get readingListEditorEditTitle => 'Edit reading list';

  @override
  String get readingListEditorLoading => 'Loading the reading list';

  @override
  String get readingListEditorSignInTitle => 'Sign in to continue';

  @override
  String get readingListEditorSignInMessage => 'Reading lists are saved to your account.';

  @override
  String get readingListEditorNotFoundTitle => 'List not found';

  @override
  String get readingListEditorNotFoundMessage => 'This reading list does not exist or is not yours.';

  @override
  String get readingListEditorLoadErrorTitle => 'The reading list could not be loaded';

  @override
  String get readingListEditorSessionEndedTitle => 'You are no longer signed in as before';

  @override
  String get readingListEditorSessionEndedMessage => 'The account changed while you were editing, so nothing more was saved.';

  @override
  String readingListEditorStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get readingListEditorBack => 'Back';

  @override
  String get readingListEditorNext => 'Next';

  @override
  String get readingListEditorCreate => 'Create list';

  @override
  String get readingListEditorSave => 'Save changes';

  @override
  String get readingListEditorBlockedHint => 'Fix the fields above to continue';

  @override
  String get readingListEditorDetailsTitle => 'Details';

  @override
  String get readingListEditorDetailsHint => 'Name your list and choose who can see it.';

  @override
  String get readingListEditorNameLabel => 'Name';

  @override
  String get readingListEditorDescriptionLabel => 'Description (optional)';

  @override
  String get readingListEditorVisibilityLabel => 'Who can see it';

  @override
  String get readingListEditorPrivate => 'Private';

  @override
  String get readingListEditorPublic => 'Public';

  @override
  String get readingListEditorNameRequired => 'Give your list a name.';

  @override
  String readingListEditorTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get readingListEditorNameRefused => 'You already have a list with this name. Please choose another.';

  @override
  String get readingListEditorDescriptionRefused => 'This description was not accepted. Please change it.';

  @override
  String get readingListEditorComicsRequired => 'Pick at least one comic.';

  @override
  String readingListEditorComicsTooMany(int max) {
    return 'Pick at most $max comics.';
  }

  @override
  String get readingListEditorComicsRefused => 'These comics were not accepted. Please change your picks.';

  @override
  String get readingListEditorComicsTitle => 'Pick comics';

  @override
  String get readingListEditorSearchLabel => 'Search comics by title';

  @override
  String get readingListEditorSearchClear => 'Clear search';

  @override
  String readingListEditorPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comics picked',
      one: '1 comic picked',
      zero: 'No comics picked yet',
    );
    return '$_temp0';
  }

  @override
  String readingListEditorNoResults(String query) {
    return 'No comic title starts with “$query”.';
  }

  @override
  String get readingListEditorSearchErrorTitle => 'The comics could not be loaded';

  @override
  String get readingListEditorSearching => 'Searching comics';

  @override
  String readingListEditorAddComic(String title) {
    return 'Add $title';
  }

  @override
  String readingListEditorRemoveComic(String title) {
    return 'Remove $title';
  }

  @override
  String get readingListEditorReviewTitle => 'Order and review';

  @override
  String get readingListEditorNoDescription => 'No description';

  @override
  String get readingListEditorOrderTitle => 'Reading order';

  @override
  String get readingListEditorOrderHint => 'Drag a comic, or use the arrows, to change the order.';

  @override
  String readingListEditorMoveUp(String title) {
    return 'Move $title up';
  }

  @override
  String readingListEditorMoveDown(String title) {
    return 'Move $title down';
  }

  @override
  String get readingListEditorSaving => 'Saving the list';

  @override
  String get readingListEditorSaveFailed => 'The list could not be saved';
}

/// The translations for English (`en_XA`).
class ReadingListEditorL10nEnXa extends ReadingListEditorL10nEn {
  ReadingListEditorL10nEnXa(): super('en_XA');

  @override
  String get readingListEditorTitle => '[Ŕéàðíñĝ ļíšţ ~~~~~]';

  @override
  String get readingListEditorNewTitle => '[Ñéŵ ŕéàðíñĝ ļíšţ ~~~~~~]';

  @override
  String get readingListEditorEditTitle => '[Éðíţ ŕéàðíñĝ ļíšţ ~~~~~~~]';

  @override
  String get readingListEditorLoading => '[Ļóàðíñĝ ţĥé ŕéàðíñĝ ļíšţ ~~~~~~~~~~]';

  @override
  String get readingListEditorSignInTitle => '[Šíĝñ íñ ţó çóñţíñúé ~~~~~~~~]';

  @override
  String get readingListEditorSignInMessage => '[Ŕéàðíñĝ ļíšţš àŕé šàvéð ţó ýóúŕ àççóúñţ. ~~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorNotFoundTitle => '[Ļíšţ ñóţ ƒóúñð ~~~~~~]';

  @override
  String get readingListEditorNotFoundMessage => '[Ţĥíš ŕéàðíñĝ ļíšţ ðóéš ñóţ éxíšţ óŕ íš ñóţ ýóúŕš. ~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorLoadErrorTitle => '[Ţĥé ŕéàðíñĝ ļíšţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorSessionEndedTitle => '[Ýóú àŕé ñó ļóñĝéŕ šíĝñéð íñ àš ƀéƒóŕé ~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorSessionEndedMessage => '[Ţĥé àççóúñţ çĥàñĝéð ŵĥíļé ýóú ŵéŕé éðíţíñĝ, šó ñóţĥíñĝ ɱóŕé ŵàš šàvéð. ~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String readingListEditorStep(int step, int total) {
    return '[Šţéþ $step óƒ $total ~~~~]';
  }

  @override
  String get readingListEditorBack => '[Ɓàçķ ~~]';

  @override
  String get readingListEditorNext => '[Ñéxţ ~~]';

  @override
  String get readingListEditorCreate => '[Çŕéàţé ļíšţ ~~~~]';

  @override
  String get readingListEditorSave => '[Šàvé çĥàñĝéš ~~~~~]';

  @override
  String get readingListEditorBlockedHint => '[Ƒíx ţĥé ƒíéļðš àƀóvé ţó çóñţíñúé ~~~~~~~~~~~~~]';

  @override
  String get readingListEditorDetailsTitle => '[Ðéţàíļš ~~~]';

  @override
  String get readingListEditorDetailsHint => '[Ñàɱé ýóúŕ ļíšţ àñð çĥóóšé ŵĥó çàñ šéé íţ. ~~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorNameLabel => '[Ñàɱé ~~]';

  @override
  String get readingListEditorDescriptionLabel => '[Ðéšçŕíþţíóñ (óþţíóñàļ) ~~~~~~~~~]';

  @override
  String get readingListEditorVisibilityLabel => '[Ŵĥó çàñ šéé íţ ~~~~~~]';

  @override
  String get readingListEditorPrivate => '[Þŕívàţé ~~~]';

  @override
  String get readingListEditorPublic => '[Þúƀļíç ~~]';

  @override
  String get readingListEditorNameRequired => '[Ĝívé ýóúŕ ļíšţ à ñàɱé. ~~~~~~~~~]';

  @override
  String readingListEditorTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~]';
  }

  @override
  String get readingListEditorNameRefused => '[Ýóú àļŕéàðý ĥàvé à ļíšţ ŵíţĥ ţĥíš ñàɱé. Þļéàšé çĥóóšé àñóţĥéŕ. ~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorDescriptionRefused => '[Ţĥíš ðéšçŕíþţíóñ ŵàš ñóţ àççéþţéð. Þļéàšé çĥàñĝé íţ. ~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorComicsRequired => '[Þíçķ àţ ļéàšţ óñé çóɱíç. ~~~~~~~~~~]';

  @override
  String readingListEditorComicsTooMany(int max) {
    return '[Þíçķ àţ ɱóšţ $max çóɱíçš. ~~~~~~~~]';
  }

  @override
  String get readingListEditorComicsRefused => '[Ţĥéšé çóɱíçš ŵéŕé ñóţ àççéþţéð. Þļéàšé çĥàñĝé ýóúŕ þíçķš. ~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get readingListEditorComicsTitle => '[Þíçķ çóɱíçš ~~~~]';

  @override
  String get readingListEditorSearchLabel => '[Šéàŕçĥ çóɱíçš ƀý ţíţļé ~~~~~~~~~]';

  @override
  String get readingListEditorSearchClear => '[Çļéàŕ šéàŕçĥ ~~~~~]';

  @override
  String readingListEditorPickedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çóɱíçš þíçķéð',
      one: '1 çóɱíç þíçķéð',
      zero: 'Ñó çóɱíçš þíçķéð ýéţ',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String readingListEditorNoResults(String query) {
    return '[Ñó çóɱíç ţíţļé šţàŕţš ŵíţĥ “$query”. ~~~~~~~~~~~~]';
  }

  @override
  String get readingListEditorSearchErrorTitle => '[Ţĥé çóɱíçš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get readingListEditorSearching => '[Šéàŕçĥíñĝ çóɱíçš ~~~~~~]';

  @override
  String readingListEditorAddComic(String title) {
    return '[Àðð $title ~~]';
  }

  @override
  String readingListEditorRemoveComic(String title) {
    return '[Ŕéɱóvé $title ~~~]';
  }

  @override
  String get readingListEditorReviewTitle => '[Óŕðéŕ àñð ŕévíéŵ ~~~~~~]';

  @override
  String get readingListEditorNoDescription => '[Ñó ðéšçŕíþţíóñ ~~~~~~]';

  @override
  String get readingListEditorOrderTitle => '[Ŕéàðíñĝ óŕðéŕ ~~~~~]';

  @override
  String get readingListEditorOrderHint => '[Ðŕàĝ à çóɱíç, óŕ úšé ţĥé àŕŕóŵš, ţó çĥàñĝé ţĥé óŕðéŕ. ~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String readingListEditorMoveUp(String title) {
    return '[Ṁóvé $title úþ ~~~]';
  }

  @override
  String readingListEditorMoveDown(String title) {
    return '[Ṁóvé $title ðóŵñ ~~~~]';
  }

  @override
  String get readingListEditorSaving => '[Šàvíñĝ ţĥé ļíšţ ~~~~~~]';

  @override
  String get readingListEditorSaveFailed => '[Ţĥé ļíšţ çóúļð ñóţ ƀé šàvéð ~~~~~~~~~~~]';
}
