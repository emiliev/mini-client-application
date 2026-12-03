// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_details_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ComicsDetailsL10nEn extends ComicsDetailsL10n {
  ComicsDetailsL10nEn([String locale = 'en']) : super(locale);

  @override
  String get comicsDetailsTitle => 'Comic';

  @override
  String get comicsDetailsLoading => 'Loading the comic';

  @override
  String get comicsDetailsErrorTitle => 'The comic could not be loaded';

  @override
  String get comicsDetailsNotFoundTitle => 'Comic not found';

  @override
  String get comicsDetailsNotFoundMessage => 'This comic does not exist or is no longer available.';

  @override
  String comicsDetailsIssue(int number) {
    return 'Issue #$number';
  }

  @override
  String comicsDetailsCoverLabel(String title) {
    return 'Cover of $title';
  }

  @override
  String get comicsDetailsSynopsis => 'Synopsis';

  @override
  String get comicsDetailsFacts => 'Details';

  @override
  String get comicsDetailsFactIssue => 'Issue';

  @override
  String comicsDetailsFactIssueValue(int number) {
    return '#$number';
  }

  @override
  String get comicsDetailsFactPrice => 'Price';

  @override
  String get comicsDetailsFactPages => 'Pages';

  @override
  String get comicsDetailsFactReleased => 'Released';

  @override
  String get comicsDetailsCreators => 'Creators';

  @override
  String get comicsDetailsCharacters => 'Characters';

  @override
  String get comicsDetailsRoleWriter => 'Writer';

  @override
  String get comicsDetailsRolePenciller => 'Penciller';

  @override
  String get comicsDetailsRoleInker => 'Inker';

  @override
  String get comicsDetailsRoleColorist => 'Colorist';

  @override
  String get comicsDetailsRoleLetterer => 'Letterer';

  @override
  String get comicsDetailsRoleCoverArtist => 'Cover artist';

  @override
  String get comicsDetailsFavouriteAdd => 'Add to favourites';

  @override
  String get comicsDetailsFavouriteRemove => 'Remove from favourites';

  @override
  String get comicsDetailsFavouriteSaveFailed => 'Your favourites could not be updated. Please try again.';

  @override
  String get comicsDetailsFavouriteLoadFailed => 'Your favourites could not be checked.';
}

/// The translations for English (`en_XA`).
class ComicsDetailsL10nEnXa extends ComicsDetailsL10nEn {
  ComicsDetailsL10nEnXa(): super('en_XA');

  @override
  String get comicsDetailsTitle => '[Çóɱíç ~~]';

  @override
  String get comicsDetailsLoading => '[Ļóàðíñĝ ţĥé çóɱíç ~~~~~~~]';

  @override
  String get comicsDetailsErrorTitle => '[Ţĥé çóɱíç çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get comicsDetailsNotFoundTitle => '[Çóɱíç ñóţ ƀóúñð ~~~~~~]';

  @override
  String get comicsDetailsNotFoundMessage => '[Ţĥíš çóɱíç ðóéš ñóţ éxíšţ óŕ íš ñó ļóñĝéŕ àvàíļàƀļé. ~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String comicsDetailsIssue(int number) {
    return '[Íššúé #$number ~~~~]';
  }

  @override
  String comicsDetailsCoverLabel(String title) {
    return '[Çóvéŕ óƒ $title ~~~~]';
  }

  @override
  String get comicsDetailsSynopsis => '[Šýñóþšíš ~~~]';

  @override
  String get comicsDetailsFacts => '[Ðéţàíļš ~~~]';

  @override
  String get comicsDetailsFactIssue => '[Íššúé ~~]';

  @override
  String comicsDetailsFactIssueValue(int number) {
    return '#$number';
  }

  @override
  String get comicsDetailsFactPrice => '[Þŕíçé ~~]';

  @override
  String get comicsDetailsFactPages => '[Þàĝéš ~~]';

  @override
  String get comicsDetailsFactReleased => '[Ŕéļéàšéð ~~~]';

  @override
  String get comicsDetailsCreators => '[Çŕéàţóŕš ~~~]';

  @override
  String get comicsDetailsCharacters => '[Çĥàŕàçţéŕš ~~~~]';

  @override
  String get comicsDetailsRoleWriter => '[Ŵŕíţéŕ ~~]';

  @override
  String get comicsDetailsRolePenciller => '[Þéñçíļļéŕ ~~~]';

  @override
  String get comicsDetailsRoleInker => '[Íñķéŕ ~~]';

  @override
  String get comicsDetailsRoleColorist => '[Çóļóŕíšţ ~~~]';

  @override
  String get comicsDetailsRoleLetterer => '[Ļéţţéŕéŕ ~~~]';

  @override
  String get comicsDetailsRoleCoverArtist => '[Çóvéŕ àŕţíšţ ~~~~]';

  @override
  String get comicsDetailsFavouriteAdd => '[Àðð ţó ƒàvóúŕíţéš ~~~~~~~]';

  @override
  String get comicsDetailsFavouriteRemove => '[Ŕéɱóvé ƒŕóɱ ƒàvóúŕíţéš ~~~~~~~~~]';

  @override
  String get comicsDetailsFavouriteSaveFailed => '[Ýóúŕ ƒàvóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. Þļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get comicsDetailsFavouriteLoadFailed => '[Ýóúŕ ƒàvóúŕíţéš çóúļð ñóţ ƀé çĥéçķéð. ~~~~~~~~~~~~~~~]';
}
