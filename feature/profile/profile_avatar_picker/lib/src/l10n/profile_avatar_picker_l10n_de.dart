// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_avatar_picker_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ProfileAvatarPickerL10nDe extends ProfileAvatarPickerL10n {
  ProfileAvatarPickerL10nDe([String locale = 'de']) : super(locale);

  @override
  String get profileAvatarPickerTitle => 'Avatar';

  @override
  String get profileAvatarPickerLoading => 'Avatar: wird geladen';

  @override
  String get profileAvatarPickerErrorTitle => 'Avatar konnte nicht geladen werden';

  @override
  String get profileAvatarPickerNotFoundTitle => 'Avatar nicht gefunden';

  @override
  String get profileAvatarPickerNotFoundMessage => 'Das gibt es nicht.';

  @override
  String get profileAvatarPickerFavouriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get profileAvatarPickerFavouriteRemove => 'Aus Favoriten entfernen';

  @override
  String get profileAvatarPickerFavouriteSaveFailed => 'Deine Favoriten konnten nicht aktualisiert werden.';

  @override
  String get profileAvatarPickerFavouriteLoadFailed => 'Deine Favoriten konnten nicht geprüft werden.';
}
