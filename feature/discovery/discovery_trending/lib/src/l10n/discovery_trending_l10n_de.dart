// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_trending_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DiscoveryTrendingL10nDe extends DiscoveryTrendingL10n {
  DiscoveryTrendingL10nDe([String locale = 'de']) : super(locale);

  @override
  String get discoveryTrendingTitle => 'Im Trend';

  @override
  String get discoveryTrendingLoading => 'Ausgaben werden geladen';

  @override
  String get discoveryTrendingEmptyTitle => 'Noch keine Ausgaben';

  @override
  String get discoveryTrendingEmptyMessage => 'Neue Ausgaben erscheinen hier.';

  @override
  String get discoveryTrendingErrorTitle => 'Ausgaben konnten nicht geladen werden';

  @override
  String get discoveryTrendingLoadMoreFailed => 'Weitere Ausgaben konnten nicht geladen werden.';

  @override
  String get discoveryTrendingPreviewOpenDetails => 'Details öffnen';

  @override
  String discoveryTrendingShown(int count) {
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
