// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_overview_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ProfileOverviewL10nDe extends ProfileOverviewL10n {
  ProfileOverviewL10nDe([String locale = 'de']) : super(locale);

  @override
  String get profileOverviewTitle => 'Mein Profil';

  @override
  String profileOverviewSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get profileOverviewTeams => 'Lieblingsteams';

  @override
  String get profileOverviewTeamsError => 'Teams konnten nicht geladen werden.';

  @override
  String get profileOverviewTeamsEmpty => 'Gerade keine Teams.';

  @override
  String get profileOverviewPlaces => 'Besuchte Orte';

  @override
  String get profileOverviewPlacesError => 'Orte konnten nicht geladen werden.';

  @override
  String get profileOverviewPlacesEmpty => 'Gerade keine Orte.';

  @override
  String get profileOverviewCreators => 'Gefolgte Kreative';

  @override
  String get profileOverviewCreatorsError => 'Kreative konnten nicht geladen werden.';

  @override
  String get profileOverviewCreatorsEmpty => 'Gerade keine Kreative.';
}
