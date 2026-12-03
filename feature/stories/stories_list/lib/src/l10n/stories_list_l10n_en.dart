// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoriesListL10nEn extends StoriesListL10n {
  StoriesListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storiesListTitle => 'Stories';

  @override
  String get storiesListLoading => 'Loading stories';

  @override
  String get storiesListEmptyTitle => 'No stories yet';

  @override
  String get storiesListEmptyMessage => 'New stories will show up here.';

  @override
  String get storiesListErrorTitle => 'Stories could not be loaded';

  @override
  String get storiesListLoadMoreFailed => 'Could not load more stories.';

  @override
  String get storiesListPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class StoriesListL10nEnXa extends StoriesListL10nEn {
  StoriesListL10nEnXa(): super('en_XA');

  @override
  String get storiesListTitle => '[Šţóŕíéš ~~~]';

  @override
  String get storiesListLoading => '[Ļóàðíñĝ šţóŕíéš ~~~~~~]';

  @override
  String get storiesListEmptyTitle => '[Ñó šţóŕíéš ýéţ ~~~~~~]';

  @override
  String get storiesListEmptyMessage => '[Ñéŵ šţóŕíéš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get storiesListErrorTitle => '[Šţóŕíéš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~]';

  @override
  String get storiesListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé šţóŕíéš. ~~~~~~~~~~~~]';

  @override
  String get storiesListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
