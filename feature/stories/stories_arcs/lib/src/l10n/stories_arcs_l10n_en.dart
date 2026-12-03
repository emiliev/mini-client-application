// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'stories_arcs_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoriesArcsL10nEn extends StoriesArcsL10n {
  StoriesArcsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storiesArcsTitle => 'Story arcs';

  @override
  String get storiesArcsLoading => 'Loading arcs';

  @override
  String get storiesArcsEmptyTitle => 'No arcs yet';

  @override
  String get storiesArcsEmptyMessage => 'New arcs will show up here.';

  @override
  String get storiesArcsErrorTitle => 'Arcs could not be loaded';

  @override
  String get storiesArcsLoadMoreFailed => 'Could not load more arcs.';

  @override
  String get storiesArcsPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class StoriesArcsL10nEnXa extends StoriesArcsL10nEn {
  StoriesArcsL10nEnXa(): super('en_XA');

  @override
  String get storiesArcsTitle => '[Šţóŕý àŕçš ~~~~]';

  @override
  String get storiesArcsLoading => '[Ļóàðíñĝ àŕçš ~~~~~]';

  @override
  String get storiesArcsEmptyTitle => '[Ñó àŕçš ýéţ ~~~~~]';

  @override
  String get storiesArcsEmptyMessage => '[Ñéŵ àŕçš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~]';

  @override
  String get storiesArcsErrorTitle => '[Àŕçš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~]';

  @override
  String get storiesArcsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé àŕçš. ~~~~~~~~~~]';

  @override
  String get storiesArcsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
