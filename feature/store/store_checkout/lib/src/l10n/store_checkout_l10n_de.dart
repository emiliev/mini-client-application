// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_checkout_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StoreCheckoutL10nDe extends StoreCheckoutL10n {
  StoreCheckoutL10nDe([String locale = 'de']) : super(locale);

  @override
  String get storeCheckoutTitle => 'Kasse';

  @override
  String storeCheckoutStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get storeCheckoutBack => 'Zurück';

  @override
  String get storeCheckoutNext => 'Weiter';

  @override
  String get storeCheckoutCreate => 'Bestellung senden';

  @override
  String get storeCheckoutBlockedHint => 'Fülle das Formular aus, um fortzufahren.';

  @override
  String get storeCheckoutSessionEndedTitle => 'Du bist nicht mehr wie zuvor angemeldet';

  @override
  String get storeCheckoutSessionEndedMessage => 'Das Konto hat sich geändert, deshalb wurde nichts mehr gespeichert.';

  @override
  String get storeCheckoutSaving => 'Bestellung wird gespeichert';

  @override
  String get storeCheckoutReferenceLabel => 'Bestellreferenz';

  @override
  String get storeCheckoutReferenceRequired => 'Gib etwas ein.';

  @override
  String storeCheckoutReferenceTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get storeCheckoutReferenceRefused => 'Das wurde nicht akzeptiert.';

  @override
  String get storeCheckoutNoteLabel => 'Hinweis für den Shop';

  @override
  String get storeCheckoutNoteRequired => 'Gib etwas ein.';

  @override
  String storeCheckoutNoteTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get storeCheckoutNoteRefused => 'Das wurde nicht akzeptiert.';
}
