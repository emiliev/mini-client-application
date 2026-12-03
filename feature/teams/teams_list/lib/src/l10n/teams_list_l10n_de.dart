// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class TeamsListL10nDe extends TeamsListL10n {
  TeamsListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get teamsListTitle => 'Teams';

  @override
  String get teamsListLoading => 'Teams werden geladen';

  @override
  String get teamsListEmptyTitle => 'Noch keine Teams';

  @override
  String get teamsListEmptyMessage => 'Neue Teams erscheinen hier.';

  @override
  String get teamsListErrorTitle => 'Teams konnten nicht geladen werden';

  @override
  String get teamsListLoadMoreFailed => 'Weitere Teams konnten nicht geladen werden.';

  @override
  String get teamsListPreviewOpenDetails => 'Details öffnen';
}
