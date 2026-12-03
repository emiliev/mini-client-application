// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'developer_network_inspector_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DeveloperNetworkInspectorL10nEn extends DeveloperNetworkInspectorL10n {
  DeveloperNetworkInspectorL10nEn([String locale = 'en']) : super(locale);

  @override
  String get developerNetworkInspectorTitle => 'Network inspector';

  @override
  String get developerNetworkInspectorLoading => 'Loading requests';

  @override
  String get developerNetworkInspectorEmptyTitle => 'No requests yet';

  @override
  String get developerNetworkInspectorEmptyMessage => 'New requests will show up here.';

  @override
  String get developerNetworkInspectorErrorTitle => 'Requests could not be loaded';

  @override
  String get developerNetworkInspectorLoadMoreFailed => 'Could not load more requests.';

  @override
  String get developerNetworkInspectorPreviewOpenDetails => 'Open details';

  @override
  String developerNetworkInspectorShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: 'One request',
      zero: 'No requests',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class DeveloperNetworkInspectorL10nEnXa extends DeveloperNetworkInspectorL10nEn {
  DeveloperNetworkInspectorL10nEnXa(): super('en_XA');

  @override
  String get developerNetworkInspectorTitle => '[Ñéţŵóŕķ íñšþéçţóŕ ~~~~~~~]';

  @override
  String get developerNetworkInspectorLoading => '[Ļóàðíñĝ ŕéǫúéšţš ~~~~~~~]';

  @override
  String get developerNetworkInspectorEmptyTitle => '[Ñó ŕéǫúéšţš ýéţ ~~~~~~]';

  @override
  String get developerNetworkInspectorEmptyMessage => '[Ñéŵ ŕéǫúéšţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get developerNetworkInspectorErrorTitle => '[Réǫúéšţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get developerNetworkInspectorLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ŕéǫúéšţš. ~~~~~~~~~~~~]';

  @override
  String get developerNetworkInspectorPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String developerNetworkInspectorShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ŕéǫúéšţš',
      one: 'Óñé ŕéǫúéšţ',
      zero: 'Ñó ŕéǫúéšţš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
