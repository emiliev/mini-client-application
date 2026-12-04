// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_recommendations_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DiscoveryRecommendationsL10nDe extends DiscoveryRecommendationsL10n {
  DiscoveryRecommendationsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get discoveryRecommendationsTitle => 'Für dich empfohlen';

  @override
  String get discoveryRecommendationsLoading => 'Reihen werden geladen';

  @override
  String get discoveryRecommendationsEmptyTitle => 'Noch keine Reihen';

  @override
  String get discoveryRecommendationsEmptyMessage => 'Neue Reihen erscheinen hier.';

  @override
  String get discoveryRecommendationsErrorTitle => 'Reihen konnten nicht geladen werden';

  @override
  String get discoveryRecommendationsLoadMoreFailed => 'Weitere Reihen konnten nicht geladen werden.';

  @override
  String get discoveryRecommendationsPreviewOpenDetails => 'Details öffnen';

  @override
  String discoveryRecommendationsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Reihen',
      one: '1 Reihe',
      zero: 'Keine Reihen',
    );
    return '$_temp0';
  }
}
