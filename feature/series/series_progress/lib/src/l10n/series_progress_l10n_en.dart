// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'series_progress_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SeriesProgressL10nEn extends SeriesProgressL10n {
  SeriesProgressL10nEn([String locale = 'en']) : super(locale);

  @override
  String get seriesProgressTitle => 'Reading progress';

  @override
  String seriesProgressSectionLoading(String section) {
    return 'Loading $section';
  }

  @override
  String get seriesProgressContinueReading => 'Continue reading';

  @override
  String get seriesProgressContinueReadingError => 'The issues could not be loaded.';

  @override
  String get seriesProgressContinueReadingEmpty => 'No issues right now.';

  @override
  String get seriesProgressFollowing => 'Series I follow';

  @override
  String get seriesProgressFollowingError => 'The runs could not be loaded.';

  @override
  String get seriesProgressFollowingEmpty => 'No runs right now.';

  @override
  String get seriesProgressCreators => 'Creators';

  @override
  String get seriesProgressCreatorsError => 'The creators could not be loaded.';

  @override
  String get seriesProgressCreatorsEmpty => 'No creators right now.';
}

/// The translations for English (`en_XA`).
class SeriesProgressL10nEnXa extends SeriesProgressL10nEn {
  SeriesProgressL10nEnXa(): super('en_XA');

  @override
  String get seriesProgressTitle => '[Réàðíñĝ þŕóĝŕéšš ~~~~~~~]';

  @override
  String seriesProgressSectionLoading(String section) {
    return '[Ļóàðíñĝ $section ~~~~~~~]';
  }

  @override
  String get seriesProgressContinueReading => '[Çóñţíñúé ŕéàðíñĝ ~~~~~~~]';

  @override
  String get seriesProgressContinueReadingError => '[Ţĥé íššúéš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~]';

  @override
  String get seriesProgressContinueReadingEmpty => '[Ñó íššúéš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get seriesProgressFollowing => '[Šéŕíéš Í fóļļóŵ ~~~~~~]';

  @override
  String get seriesProgressFollowingError => '[Ţĥé ŕúñš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~]';

  @override
  String get seriesProgressFollowingEmpty => '[Ñó ŕúñš ŕíĝĥţ ñóŵ. ~~~~~~~~]';

  @override
  String get seriesProgressCreators => '[Çŕéàţóŕš ~~~~]';

  @override
  String get seriesProgressCreatorsError => '[Ţĥé çŕéàţóŕš çóúļð ñóţ ƀé ļóàðéð. ~~~~~~~~~~~~~~]';

  @override
  String get seriesProgressCreatorsEmpty => '[Ñó çŕéàţóŕš ŕíĝĥţ ñóŵ. ~~~~~~~~~]';
}
