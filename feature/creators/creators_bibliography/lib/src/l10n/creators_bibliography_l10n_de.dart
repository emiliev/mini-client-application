// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_bibliography_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CreatorsBibliographyL10nDe extends CreatorsBibliographyL10n {
  CreatorsBibliographyL10nDe([String locale = 'de']) : super(locale);

  @override
  String get creatorsBibliographyTitle => 'Bibliografie';

  @override
  String get creatorsBibliographyLoading => 'Ausgaben werden geladen';

  @override
  String get creatorsBibliographyEmptyTitle => 'Noch keine Ausgaben';

  @override
  String get creatorsBibliographyEmptyMessage => 'Neue Ausgaben erscheinen hier.';

  @override
  String get creatorsBibliographyErrorTitle => 'Ausgaben konnten nicht geladen werden';

  @override
  String get creatorsBibliographyLoadMoreFailed => 'Weitere Ausgaben konnten nicht geladen werden.';

  @override
  String get creatorsBibliographyPreviewOpenDetails => 'Details öffnen';

  @override
  String creatorsBibliographyShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ausgaben',
      one: '1 Ausgabe',
      zero: 'Keine Ausgaben',
    );
    return '$_temp0';
  }
}
