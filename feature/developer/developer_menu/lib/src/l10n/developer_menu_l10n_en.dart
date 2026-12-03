// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'developer_menu_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DeveloperMenuL10nEn extends DeveloperMenuL10n {
  DeveloperMenuL10nEn([String locale = 'en']) : super(locale);

  @override
  String get developerMenuTitle => 'Developer menu';

  @override
  String get developerMenuRowLatency => 'Backend latency';

  @override
  String get developerMenuRowFailures => 'Injected failures';

  @override
  String get developerMenuRowScenarios => 'Scenarios';
}

/// The translations for English (`en_XA`).
class DeveloperMenuL10nEnXa extends DeveloperMenuL10nEn {
  DeveloperMenuL10nEnXa(): super('en_XA');

  @override
  String get developerMenuTitle => '[Ðéṽéļóþéŕ ɱéñú ~~~~~~]';

  @override
  String get developerMenuRowLatency => '[Bàçķéñð ļàţéñçý ~~~~~~]';

  @override
  String get developerMenuRowFailures => '[Íñĵéçţéð fàíļúŕéš ~~~~~~~]';

  @override
  String get developerMenuRowScenarios => '[Šçéñàŕíóš ~~~~]';
}
