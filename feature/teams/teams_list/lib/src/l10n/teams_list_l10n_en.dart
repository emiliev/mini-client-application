// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TeamsListL10nEn extends TeamsListL10n {
  TeamsListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get teamsListTitle => 'Teams';

  @override
  String get teamsListLoading => 'Loading teams';

  @override
  String get teamsListEmptyTitle => 'No teams yet';

  @override
  String get teamsListEmptyMessage => 'New teams will show up here.';

  @override
  String get teamsListErrorTitle => 'Teams could not be loaded';

  @override
  String get teamsListLoadMoreFailed => 'Could not load more teams.';

  @override
  String get teamsListPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class TeamsListL10nEnXa extends TeamsListL10nEn {
  TeamsListL10nEnXa(): super('en_XA');

  @override
  String get teamsListTitle => '[Ţéàɱš ~~]';

  @override
  String get teamsListLoading => '[Ļóàðíñĝ ţéàɱš ~~~~~~]';

  @override
  String get teamsListEmptyTitle => '[Ñó ţéàɱš ýéţ ~~~~~]';

  @override
  String get teamsListEmptyMessage => '[Ñéŵ ţéàɱš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get teamsListErrorTitle => '[Ţéàɱš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~]';

  @override
  String get teamsListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ţéàɱš. ~~~~~~~~~~~]';

  @override
  String get teamsListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
