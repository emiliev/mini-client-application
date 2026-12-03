// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_bibliography_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CreatorsBibliographyL10nEn extends CreatorsBibliographyL10n {
  CreatorsBibliographyL10nEn([String locale = 'en']) : super(locale);

  @override
  String get creatorsBibliographyTitle => 'Bibliography';

  @override
  String get creatorsBibliographyLoading => 'Loading issues';

  @override
  String get creatorsBibliographyEmptyTitle => 'No issues yet';

  @override
  String get creatorsBibliographyEmptyMessage => 'New issues will show up here.';

  @override
  String get creatorsBibliographyErrorTitle => 'Issues could not be loaded';

  @override
  String get creatorsBibliographyLoadMoreFailed => 'Could not load more issues.';

  @override
  String get creatorsBibliographyPreviewOpenDetails => 'Open details';

  @override
  String creatorsBibliographyShown(int count) {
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
class CreatorsBibliographyL10nEnXa extends CreatorsBibliographyL10nEn {
  CreatorsBibliographyL10nEnXa(): super('en_XA');

  @override
  String get creatorsBibliographyTitle => '[Bíƀļíóĝŕàþĥý ~~~~~]';

  @override
  String get creatorsBibliographyLoading => '[Ļóàðíñĝ íššúéš ~~~~~~]';

  @override
  String get creatorsBibliographyEmptyTitle => '[Ñó íššúéš ýéţ ~~~~~~]';

  @override
  String get creatorsBibliographyEmptyMessage => '[Ñéŵ íššúéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get creatorsBibliographyErrorTitle => '[Íššúéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get creatorsBibliographyLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé íššúéš. ~~~~~~~~~~~]';

  @override
  String get creatorsBibliographyPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String creatorsBibliographyShown(int count) {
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
