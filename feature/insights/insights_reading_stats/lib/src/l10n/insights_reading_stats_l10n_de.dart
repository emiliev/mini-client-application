// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'insights_reading_stats_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class InsightsReadingStatsL10nDe extends InsightsReadingStatsL10n {
  InsightsReadingStatsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get insightsReadingStatsTitle => 'Lesestatistik';

  @override
  String insightsReadingStatsSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get insightsReadingStatsRecent => 'Zuletzt gelesen';

  @override
  String get insightsReadingStatsRecentError => 'Besuche konnten nicht geladen werden.';

  @override
  String get insightsReadingStatsRecentEmpty => 'Gerade keine Besuche.';

  @override
  String get insightsReadingStatsDownloads => 'Downloads';

  @override
  String get insightsReadingStatsDownloadsError => 'Downloads konnten nicht geladen werden.';

  @override
  String get insightsReadingStatsDownloadsEmpty => 'Gerade keine Downloads.';

  @override
  String get insightsReadingStatsCollection => 'Meine Sammlung';

  @override
  String get insightsReadingStatsCollectionError => 'Bände konnten nicht geladen werden.';

  @override
  String get insightsReadingStatsCollectionEmpty => 'Gerade keine Bände.';
}
