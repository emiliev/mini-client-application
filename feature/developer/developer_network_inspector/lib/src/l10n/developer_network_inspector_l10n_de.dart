// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'developer_network_inspector_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DeveloperNetworkInspectorL10nDe extends DeveloperNetworkInspectorL10n {
  DeveloperNetworkInspectorL10nDe([String locale = 'de']) : super(locale);

  @override
  String get developerNetworkInspectorTitle => 'Netzwerkinspektor';

  @override
  String get developerNetworkInspectorLoading => 'Anfragen werden geladen';

  @override
  String get developerNetworkInspectorEmptyTitle => 'Noch keine Anfragen';

  @override
  String get developerNetworkInspectorEmptyMessage => 'Neue Anfragen erscheinen hier.';

  @override
  String get developerNetworkInspectorErrorTitle => 'Anfragen konnten nicht geladen werden';

  @override
  String get developerNetworkInspectorLoadMoreFailed => 'Weitere Anfragen konnten nicht geladen werden.';

  @override
  String get developerNetworkInspectorPreviewOpenDetails => 'Details öffnen';

  @override
  String developerNetworkInspectorShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Anfragen',
      one: '1 Anfrage',
      zero: 'Keine Anfragen',
    );
    return '$_temp0';
  }
}
