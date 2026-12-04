// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'help_glossary_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class HelpGlossaryL10nEn extends HelpGlossaryL10n {
  HelpGlossaryL10nEn([String locale = 'en']) : super(locale);

  @override
  String get helpGlossaryTitle => 'Glossary';

  @override
  String get helpGlossaryLoading => 'Loading terms';

  @override
  String get helpGlossaryEmptyTitle => 'No terms yet';

  @override
  String get helpGlossaryEmptyMessage => 'New terms will show up here.';

  @override
  String get helpGlossaryErrorTitle => 'Terms could not be loaded';

  @override
  String get helpGlossaryLoadMoreFailed => 'Could not load more terms.';

  @override
  String get helpGlossaryPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class HelpGlossaryL10nEnXa extends HelpGlossaryL10nEn {
  HelpGlossaryL10nEnXa(): super('en_XA');

  @override
  String get helpGlossaryTitle => '[Ĝļóššàŕý ~~~~]';

  @override
  String get helpGlossaryLoading => '[Ļóàðíñĝ ţéŕɱš ~~~~~~]';

  @override
  String get helpGlossaryEmptyTitle => '[Ñó ţéŕɱš ýéţ ~~~~~]';

  @override
  String get helpGlossaryEmptyMessage => '[Ñéŵ ţéŕɱš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~]';

  @override
  String get helpGlossaryErrorTitle => '[Ţéŕɱš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~]';

  @override
  String get helpGlossaryLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ţéŕɱš. ~~~~~~~~~~~]';

  @override
  String get helpGlossaryPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
