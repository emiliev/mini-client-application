// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'characters_appearances_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CharactersAppearancesL10nEn extends CharactersAppearancesL10n {
  CharactersAppearancesL10nEn([String locale = 'en']) : super(locale);

  @override
  String get charactersAppearancesTitle => 'Appearances';

  @override
  String get charactersAppearancesLoading => 'Loading appearances';

  @override
  String get charactersAppearancesEmptyTitle => 'No appearances yet';

  @override
  String get charactersAppearancesEmptyMessage => 'New appearances will show up here.';

  @override
  String get charactersAppearancesErrorTitle => 'Appearances could not be loaded';

  @override
  String get charactersAppearancesLoadMoreFailed => 'Could not load more appearances.';

  @override
  String get charactersAppearancesPreviewOpenDetails => 'Open details';

  @override
  String charactersAppearancesShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appearances',
      one: 'One appearance',
      zero: 'No appearances',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class CharactersAppearancesL10nEnXa extends CharactersAppearancesL10nEn {
  CharactersAppearancesL10nEnXa(): super('en_XA');

  @override
  String get charactersAppearancesTitle => '[Àþþéàŕàñçéš ~~~~~]';

  @override
  String get charactersAppearancesLoading => '[Ļóàðíñĝ àþþéàŕàñçéš ~~~~~~~~]';

  @override
  String get charactersAppearancesEmptyTitle => '[Ñó àþþéàŕàñçéš ýéţ ~~~~~~~~]';

  @override
  String get charactersAppearancesEmptyMessage => '[Ñéŵ àþþéàŕàñçéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~~]';

  @override
  String get charactersAppearancesErrorTitle => '[Àþþéàŕàñçéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~~]';

  @override
  String get charactersAppearancesLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé àþþéàŕàñçéš. ~~~~~~~~~~~~~]';

  @override
  String get charactersAppearancesPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String charactersAppearancesShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count àþþéàŕàñçéš',
      one: 'Óñé àþþéàŕàñçé',
      zero: 'Ñó àþþéàŕàñçéš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
