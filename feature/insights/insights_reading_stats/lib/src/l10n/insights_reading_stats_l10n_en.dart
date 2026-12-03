// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'insights_reading_stats_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class InsightsReadingStatsL10nEn extends InsightsReadingStatsL10n {
  InsightsReadingStatsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get insightsReadingStatsTitle => 'Reading stats';

  @override
  String insightsReadingStatsSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get insightsReadingStatsRecent => 'Recently read';

  @override
  String get insightsReadingStatsRecentError => 'The visits could not be loaded.';

  @override
  String get insightsReadingStatsRecentEmpty => 'No visits right now.';

  @override
  String get insightsReadingStatsDownloads => 'Downloads';

  @override
  String get insightsReadingStatsDownloadsError => 'The downloads could not be loaded.';

  @override
  String get insightsReadingStatsDownloadsEmpty => 'No downloads right now.';

  @override
  String get insightsReadingStatsCollection => 'My collection';

  @override
  String get insightsReadingStatsCollectionError => 'The volumes could not be loaded.';

  @override
  String get insightsReadingStatsCollectionEmpty => 'No volumes right now.';
}

/// The translations for English (`en_XA`).
class InsightsReadingStatsL10nEnXa extends InsightsReadingStatsL10nEn {
  InsightsReadingStatsL10nEnXa(): super('en_XA');

  @override
  String get insightsReadingStatsTitle => '[Réàðíñĝ šţàţš ~~~~~~]';

  @override
  String insightsReadingStatsSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~~~~]';
  }

  @override
  String get insightsReadingStatsRecent => '[Réçéñţļý ŕéàð ~~~~~~]';

  @override
  String get insightsReadingStatsRecentError => '[Ţĥé ṽíšíţš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get insightsReadingStatsRecentEmpty => '[Ñó ṽíšíţš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get insightsReadingStatsDownloads => '[Ðóŵñļóàðš ~~~~]';

  @override
  String get insightsReadingStatsDownloadsError => '[Ţĥé ðóŵñļóàðš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get insightsReadingStatsDownloadsEmpty => '[Ñó ðóŵñļóàðš ŕíĝĥţ ñóŵ. ~~~~~~~~~~]';

  @override
  String get insightsReadingStatsCollection => '[Mý çóļļéçţíóñ ~~~~~~]';

  @override
  String get insightsReadingStatsCollectionError => '[Ţĥé ṽóļúɱéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get insightsReadingStatsCollectionEmpty => '[Ñó ṽóļúɱéš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';
}
