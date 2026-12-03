// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoriesListL10nDe extends StoriesListL10n {
  StoriesListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storiesListTitle => 'Geschichten';

  @override
  String get storiesListLoading => 'Geschichten werden geladen';

  @override
  String get storiesListEmptyTitle => 'Noch keine Geschichten';

  @override
  String get storiesListEmptyMessage => 'Neue Geschichten erscheinen hier.';

  @override
  String get storiesListErrorTitle => 'Geschichten konnten nicht geladen werden';

  @override
  String get storiesListLoadMoreFailed => 'Weitere Geschichten konnten nicht geladen werden.';

  @override
  String get storiesListPreviewOpenDetails => 'Details öffnen';
}
