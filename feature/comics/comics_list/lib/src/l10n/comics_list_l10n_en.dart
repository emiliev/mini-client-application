// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsListL10nEn extends ComicsListL10n {
  ComicsListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsListTitle => 'Comics';

  @override
  String get comicsListLoading => 'Loading issues';

  @override
  String get comicsListEmptyTitle => 'No issues yet';

  @override
  String get comicsListEmptyMessage => 'New issues will show up here.';

  @override
  String get comicsListErrorTitle => 'Issues could not be loaded';

  @override
  String get comicsListLoadMoreFailed => 'Could not load more issues.';

  @override
  String get comicsListPreviewOpenDetails => 'Open details';

  @override
  String comicsListShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count issues',
      one: 'One issue',
      zero: 'No issues',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class ComicsListL10nEnXa extends ComicsListL10nEn {
  ComicsListL10nEnXa(): super('en_XA');

  @override
  String get comicsListTitle => '[Çóɱíçš ~~~]';

  @override
  String get comicsListLoading => '[Ļóàðíñĝ íššúéš ~~~~~~]';

  @override
  String get comicsListEmptyTitle => '[Ñó íššúéš ýéţ ~~~~~~]';

  @override
  String get comicsListEmptyMessage => '[Ñéŵ íššúéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get comicsListErrorTitle => '[Íššúéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get comicsListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé íššúéš. ~~~~~~~~~~~]';

  @override
  String get comicsListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String comicsListShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count íššúéš',
      one: 'Óñé íššúé',
      zero: 'Ñó íššúéš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
