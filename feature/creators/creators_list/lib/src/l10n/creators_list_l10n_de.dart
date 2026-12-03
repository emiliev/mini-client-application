// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class CreatorsListL10nDe extends CreatorsListL10n {
  CreatorsListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get creatorsListTitle => 'Kreative';

  @override
  String get creatorsListLoading => 'Kreative werden geladen';

  @override
  String get creatorsListEmptyTitle => 'Noch keine Kreative';

  @override
  String get creatorsListEmptyMessage => 'Neue Kreative erscheinen hier.';

  @override
  String get creatorsListErrorTitle => 'Kreative konnten nicht geladen werden';

  @override
  String get creatorsListLoadMoreFailed => 'Weitere Kreative konnten nicht geladen werden.';

  @override
  String get creatorsListPreviewOpenDetails => 'Details öffnen';
}
