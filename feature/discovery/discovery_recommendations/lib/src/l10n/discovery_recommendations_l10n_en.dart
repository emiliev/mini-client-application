// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_recommendations_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DiscoveryRecommendationsL10nEn extends DiscoveryRecommendationsL10n {
  DiscoveryRecommendationsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get discoveryRecommendationsTitle => 'Recommended for you';

  @override
  String get discoveryRecommendationsLoading => 'Loading runs';

  @override
  String get discoveryRecommendationsEmptyTitle => 'No runs yet';

  @override
  String get discoveryRecommendationsEmptyMessage => 'New runs will show up here.';

  @override
  String get discoveryRecommendationsErrorTitle => 'Runs could not be loaded';

  @override
  String get discoveryRecommendationsLoadMoreFailed => 'Could not load more runs.';

  @override
  String get discoveryRecommendationsPreviewOpenDetails => 'Open details';

  @override
  String discoveryRecommendationsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count runs',
      one: 'One run',
      zero: 'No runs',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class DiscoveryRecommendationsL10nEnXa extends DiscoveryRecommendationsL10nEn {
  DiscoveryRecommendationsL10nEnXa(): super('en_XA');

  @override
  String get discoveryRecommendationsTitle => '[Réçóɱɱéñðéð fóŕ ýóú ~~~~~~~~]';

  @override
  String get discoveryRecommendationsLoading => '[Ļóàðíñĝ ŕúñš ~~~~~]';

  @override
  String get discoveryRecommendationsEmptyTitle => '[Ñó ŕúñš ýéţ ~~~~~]';

  @override
  String get discoveryRecommendationsEmptyMessage => '[Ñéŵ ŕúñš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~]';

  @override
  String get discoveryRecommendationsErrorTitle => '[Rúñš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~]';

  @override
  String get discoveryRecommendationsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ŕúñš. ~~~~~~~~~~]';

  @override
  String get discoveryRecommendationsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String discoveryRecommendationsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ŕúñš',
      one: 'Óñé ŕúñ',
      zero: 'Ñó ŕúñš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
