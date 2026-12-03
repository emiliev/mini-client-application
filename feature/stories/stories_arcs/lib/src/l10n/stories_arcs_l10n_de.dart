// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_arcs_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoriesArcsL10nDe extends StoriesArcsL10n {
  StoriesArcsL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storiesArcsTitle => 'Handlungsbögen';

  @override
  String get storiesArcsLoading => 'Handlungsbögen werden geladen';

  @override
  String get storiesArcsEmptyTitle => 'Noch keine Handlungsbögen';

  @override
  String get storiesArcsEmptyMessage => 'Neue Handlungsbögen erscheinen hier.';

  @override
  String get storiesArcsErrorTitle => 'Handlungsbögen konnten nicht geladen werden';

  @override
  String get storiesArcsLoadMoreFailed => 'Weitere Handlungsbögen konnten nicht geladen werden.';

  @override
  String get storiesArcsPreviewOpenDetails => 'Details öffnen';
}
