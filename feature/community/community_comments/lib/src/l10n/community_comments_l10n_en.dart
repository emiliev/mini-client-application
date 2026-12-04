// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'community_comments_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CommunityCommentsL10nEn extends CommunityCommentsL10n {
  CommunityCommentsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get communityCommentsTitle => 'Comments';

  @override
  String get communityCommentsLoading => 'Loading comments';

  @override
  String get communityCommentsEmptyTitle => 'No comments yet';

  @override
  String get communityCommentsEmptyMessage => 'New comments will show up here.';

  @override
  String get communityCommentsErrorTitle => 'Comments could not be loaded';

  @override
  String get communityCommentsLoadMoreFailed => 'Could not load more comments.';

  @override
  String get communityCommentsPreviewOpenDetails => 'Open details';

  @override
  String communityCommentsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comments',
      one: 'One comment',
      zero: 'No comments',
    );
    return '$_temp0';
  }
}

/// The translations for English (`en_XA`).
class CommunityCommentsL10nEnXa extends CommunityCommentsL10nEn {
  CommunityCommentsL10nEnXa(): super('en_XA');

  @override
  String get communityCommentsTitle => '[Çóɱɱéñţš ~~~~]';

  @override
  String get communityCommentsLoading => '[Ļóàðíñĝ çóɱɱéñţš ~~~~~~~]';

  @override
  String get communityCommentsEmptyTitle => '[Ñó çóɱɱéñţš ýéţ ~~~~~~]';

  @override
  String get communityCommentsEmptyMessage => '[Ñéŵ çóɱɱéñţš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get communityCommentsErrorTitle => '[Çóɱɱéñţš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get communityCommentsLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé çóɱɱéñţš. ~~~~~~~~~~~~]';

  @override
  String get communityCommentsPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';

  @override
  String communityCommentsShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çóɱɱéñţš',
      one: 'Óñé çóɱɱéñţ',
      zero: 'Ñó çóɱɱéñţš',
    );
    return '[$_temp0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }
}
