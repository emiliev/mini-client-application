// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'developer_feature_flags_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DeveloperFeatureFlagsL10nEn extends DeveloperFeatureFlagsL10n {
  DeveloperFeatureFlagsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get developerFeatureFlagsTitle => 'Feature flags';

  @override
  String get developerFeatureFlagsRowRemote => 'Remote flags';

  @override
  String get developerFeatureFlagsRowOverrides => 'Local overrides';
}

/// The translations for English (`en_XA`).
class DeveloperFeatureFlagsL10nEnXa extends DeveloperFeatureFlagsL10nEn {
  DeveloperFeatureFlagsL10nEnXa(): super('en_XA');

  @override
  String get developerFeatureFlagsTitle => '[Féàţúŕé fļàĝš ~~~~~~]';

  @override
  String get developerFeatureFlagsRowRemote => '[Réɱóţé fļàĝš ~~~~~]';

  @override
  String get developerFeatureFlagsRowOverrides => '[Ļóçàļ óṽéŕŕíðéš ~~~~~~]';
}
