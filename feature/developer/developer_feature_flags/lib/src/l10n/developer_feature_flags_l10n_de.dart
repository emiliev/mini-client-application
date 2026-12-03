// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'developer_feature_flags_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DeveloperFeatureFlagsL10nDe extends DeveloperFeatureFlagsL10n {
  DeveloperFeatureFlagsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get developerFeatureFlagsTitle => 'Feature-Flags';

  @override
  String get developerFeatureFlagsRowRemote => 'Entfernte Flags';

  @override
  String get developerFeatureFlagsRowOverrides => 'Lokale Überschreibungen';
}
