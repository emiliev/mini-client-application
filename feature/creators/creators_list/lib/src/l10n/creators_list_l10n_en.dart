// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'creators_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CreatorsListL10nEn extends CreatorsListL10n {
  CreatorsListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get creatorsListTitle => 'Creators';

  @override
  String get creatorsListLoading => 'Loading creators';

  @override
  String get creatorsListEmptyTitle => 'No creators yet';

  @override
  String get creatorsListEmptyMessage => 'New creators will show up here.';

  @override
  String get creatorsListErrorTitle => 'Creators could not be loaded';

  @override
  String get creatorsListLoadMoreFailed => 'Could not load more creators.';

  @override
  String get creatorsListPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class CreatorsListL10nEnXa extends CreatorsListL10nEn {
  CreatorsListL10nEnXa(): super('en_XA');

  @override
  String get creatorsListTitle => '[Çŕéàţóŕš ~~~~]';

  @override
  String get creatorsListLoading => '[Ļóàðíñĝ çŕéàţóŕš ~~~~~~~]';

  @override
  String get creatorsListEmptyTitle => '[Ñó çŕéàţóŕš ýéţ ~~~~~~]';

  @override
  String get creatorsListEmptyMessage => '[Ñéŵ çŕéàţóŕš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get creatorsListErrorTitle => '[Çŕéàţóŕš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get creatorsListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé çŕéàţóŕš. ~~~~~~~~~~~~]';

  @override
  String get creatorsListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
