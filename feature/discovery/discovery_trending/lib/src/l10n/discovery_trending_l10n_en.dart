// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_trending_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DiscoveryTrendingL10nEn extends DiscoveryTrendingL10n {
  DiscoveryTrendingL10nEn([String locale = 'en']) : super(locale);

  @override
  String get discoveryTrendingTitle => 'Trending';

  @override
  String get discoveryTrendingLoading => 'Loading issues';

  @override
  String get discoveryTrendingEmptyTitle => 'No issues yet';

  @override
  String get discoveryTrendingEmptyMessage => 'New issues will show up here.';

  @override
  String get discoveryTrendingErrorTitle => 'Issues could not be loaded';

  @override
  String get discoveryTrendingLoadMoreFailed => 'Could not load more issues.';

  @override
  String get discoveryTrendingPreviewOpenDetails => 'Open details';

  @override
  String discoveryTrendingShown(int count) {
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
class DiscoveryTrendingL10nEnXa extends DiscoveryTrendingL10nEn {
  DiscoveryTrendingL10nEnXa(): super('en_XA');

  @override
  String get discoveryTrendingTitle => '[Ţŕéñðíñĝ ~~~~]';

  @override
  String get discoveryTrendingLoading => '[Ļóàðíñĝ íššúéš ~~~~~~]';

  @override
  String get discoveryTrendingEmptyTitle => '[Ñó íššúéš ýéţ ~~~~~~]';

  @override
  String get discoveryTrendingEmptyMessage => '[Ñéŵ íššúéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get discoveryTrendingErrorTitle => '[Íššúéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get discoveryTrendingLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé íššúéš. ~~~~~~~~~~~]';

  @override
  String get discoveryTrendingPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String discoveryTrendingShown(int count) {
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
