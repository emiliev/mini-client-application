// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_progress_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SeriesProgressL10nDe extends SeriesProgressL10n {
  SeriesProgressL10nDe([String locale = 'de']) : super(locale);

  @override
  String get seriesProgressTitle => 'Lesefortschritt';

  @override
  String seriesProgressSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get seriesProgressContinueReading => 'Weiterlesen';

  @override
  String get seriesProgressContinueReadingError => 'Ausgaben konnten nicht geladen werden.';

  @override
  String get seriesProgressContinueReadingEmpty => 'Gerade keine Ausgaben.';

  @override
  String get seriesProgressFollowing => 'Gefolgte Serien';

  @override
  String get seriesProgressFollowingError => 'Reihen konnten nicht geladen werden.';

  @override
  String get seriesProgressFollowingEmpty => 'Gerade keine Reihen.';

  @override
  String get seriesProgressCreators => 'Kreative';

  @override
  String get seriesProgressCreatorsError => 'Kreative konnten nicht geladen werden.';

  @override
  String get seriesProgressCreatorsEmpty => 'Gerade keine Kreative.';
}
