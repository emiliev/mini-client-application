// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'notifications_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class NotificationsDetailsL10nEn extends NotificationsDetailsL10n {
  NotificationsDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get notificationsDetailsTitle => 'Notification';

  @override
  String get notificationsDetailsLoading => 'Loading the alert';

  @override
  String get notificationsDetailsErrorTitle => 'The alert could not be loaded';

  @override
  String get notificationsDetailsNotFoundTitle => 'Alert not found';

  @override
  String get notificationsDetailsNotFoundMessage => 'This alert does not exist.';

  @override
  String get notificationsDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get notificationsDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get notificationsDetailsFavouriteSaveFailed => 'Your favourites could not be updated.';

  @override
  String get notificationsDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class NotificationsDetailsL10nEnXa extends NotificationsDetailsL10nEn {
  NotificationsDetailsL10nEnXa(): super('en_XA');

  @override
  String get notificationsDetailsTitle => '[Ñóţífíçàţíóñ ~~~~~]';

  @override
  String get notificationsDetailsLoading => '[Ļóàðíñĝ ţĥé àļéŕţ ~~~~~~~]';

  @override
  String get notificationsDetailsErrorTitle => '[Ţĥé àļéŕţ çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get notificationsDetailsNotFoundTitle => '[Àļéŕţ ñóţ fóúñð ~~~~~~]';

  @override
  String get notificationsDetailsNotFoundMessage => '[Ţĥíš àļéŕţ ðóéš ñóţ éẋíšţ. ~~~~~~~~~~~]';

  @override
  String get notificationsDetailsFavouriteAdd => '[Àðð ţó fàṽóúŕíţéš ~~~~~~~]';

  @override
  String get notificationsDetailsFavouriteRemove => '[Réɱóṽé fŕóɱ fàṽóúŕíţéš ~~~~~~~~~]';

  @override
  String get notificationsDetailsFavouriteSaveFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. ~~~~~~~~~~~~~~~]';

  @override
  String get notificationsDetailsFavouriteLoadFailed => '[Ýóúŕ fàṽóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
