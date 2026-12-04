// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_home_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class DiscoveryHomeL10nEn extends DiscoveryHomeL10n {
  DiscoveryHomeL10nEn([String locale = 'en']) : super(locale);

  @override
  String get discoveryHomeTitle => 'Discover';

  @override
  String discoveryHomeSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get discoveryHomeEvents => 'Crossover events';

  @override
  String get discoveryHomeEventsError => 'The events could not be loaded.';

  @override
  String get discoveryHomeEventsEmpty => 'No events right now.';

  @override
  String get discoveryHomeIssues => 'New issues';

  @override
  String get discoveryHomeIssuesError => 'The issues could not be loaded.';

  @override
  String get discoveryHomeIssuesEmpty => 'No issues right now.';

  @override
  String get discoveryHomeNews => 'Latest news';

  @override
  String get discoveryHomeNewsError => 'The articles could not be loaded.';

  @override
  String get discoveryHomeNewsEmpty => 'No articles right now.';
}

/// The translations for English (`en_XA`).
class DiscoveryHomeL10nEnXa extends DiscoveryHomeL10nEn {
  DiscoveryHomeL10nEnXa(): super('en_XA');

  @override
  String get discoveryHomeTitle => '[Ðíšçóṽéŕ ~~~~]';

  @override
  String discoveryHomeSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~~~~]';
  }

  @override
  String get discoveryHomeEvents => '[Çŕóššóṽéŕ éṽéñţš ~~~~~~~]';

  @override
  String get discoveryHomeEventsError => '[Ţĥé éṽéñţš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get discoveryHomeEventsEmpty => '[Ñó éṽéñţš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get discoveryHomeIssues => '[Ñéŵ íššúéš ~~~~]';

  @override
  String get discoveryHomeIssuesError => '[Ţĥé íššúéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get discoveryHomeIssuesEmpty => '[Ñó íššúéš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get discoveryHomeNews => '[Ļàţéšţ ñéŵš ~~~~~]';

  @override
  String get discoveryHomeNewsError => '[Ţĥé àŕţíçļéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get discoveryHomeNewsEmpty => '[Ñó àŕţíçļéš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';
}
