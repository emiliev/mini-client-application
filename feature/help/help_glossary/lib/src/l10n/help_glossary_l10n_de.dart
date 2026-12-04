// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'help_glossary_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class HelpGlossaryL10nDe extends HelpGlossaryL10n {
  HelpGlossaryL10nDe([String locale = 'de']) : super(locale);

  @override
  String get helpGlossaryTitle => 'Glossar';

  @override
  String get helpGlossaryLoading => 'Begriffe werden geladen';

  @override
  String get helpGlossaryEmptyTitle => 'Noch keine Begriffe';

  @override
  String get helpGlossaryEmptyMessage => 'Neue Begriffe erscheinen hier.';

  @override
  String get helpGlossaryErrorTitle => 'Begriffe konnten nicht geladen werden';

  @override
  String get helpGlossaryLoadMoreFailed => 'Weitere Begriffe konnten nicht geladen werden.';

  @override
  String get helpGlossaryPreviewOpenDetails => 'Details öffnen';
}
