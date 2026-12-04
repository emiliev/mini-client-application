// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'store_checkout_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StoreCheckoutL10nEn extends StoreCheckoutL10n {
  StoreCheckoutL10nEn([String locale = 'en']) : super(locale);

  @override
  String get storeCheckoutTitle => 'Checkout';

  @override
  String storeCheckoutStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get storeCheckoutBack => 'Back';

  @override
  String get storeCheckoutNext => 'Next';

  @override
  String get storeCheckoutCreate => 'Send purchase';

  @override
  String get storeCheckoutBlockedHint => 'Fill in the form to continue.';

  @override
  String get storeCheckoutSessionEndedTitle => 'You are no longer signed in as before';

  @override
  String get storeCheckoutSessionEndedMessage => 'The account changed, so nothing more was saved.';

  @override
  String get storeCheckoutSaving => 'Saving the purchase';

  @override
  String get storeCheckoutReferenceLabel => 'Order reference';

  @override
  String get storeCheckoutReferenceRequired => 'Enter a order reference.';

  @override
  String storeCheckoutReferenceTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get storeCheckoutReferenceRefused => 'This order reference was not accepted.';

  @override
  String get storeCheckoutNoteLabel => 'Note for the store';

  @override
  String get storeCheckoutNoteRequired => 'Enter a note for the store.';

  @override
  String storeCheckoutNoteTooLong(int max) {
    return 'Use at most $max characters.';
  }

  @override
  String get storeCheckoutNoteRefused => 'This note for the store was not accepted.';
}

/// The translations for English (`en_XA`).
class StoreCheckoutL10nEnXa extends StoreCheckoutL10nEn {
  StoreCheckoutL10nEnXa(): super('en_XA');

  @override
  String get storeCheckoutTitle => '[Çĥéçķóúţ ~~~~]';

  @override
  String storeCheckoutStep(int step, int total) {
    return '[Šţéþ $step óf $total ~~~~~~~~~]';
  }

  @override
  String get storeCheckoutBack => '[Bàçķ ~~]';

  @override
  String get storeCheckoutNext => '[Ñéẋţ ~~]';

  @override
  String get storeCheckoutCreate => '[Šéñð þúŕçĥàšé ~~~~~~]';

  @override
  String get storeCheckoutBlockedHint => '[Fíļļ íñ ţĥé fóŕɱ ţó çóñţíñúé. ~~~~~~~~~~~~]';

  @override
  String get storeCheckoutSessionEndedTitle => '[Ýóú àŕé ñó ļóñĝéŕ šíĝñéð íñ àš ƀéfóŕé ~~~~~~~~~~~~~~~]';

  @override
  String get storeCheckoutSessionEndedMessage => '[Ţĥé àççóúñţ çĥàñĝéð, šó ñóţĥíñĝ ɱóŕé ŵàš šàṽéð. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get storeCheckoutSaving => '[Šàṽíñĝ ţĥé þúŕçĥàšé ~~~~~~~~]';

  @override
  String get storeCheckoutReferenceLabel => '[Óŕðéŕ ŕéféŕéñçé ~~~~~~]';

  @override
  String get storeCheckoutReferenceRequired => '[Éñţéŕ à óŕðéŕ ŕéféŕéñçé. ~~~~~~~~~~]';

  @override
  String storeCheckoutReferenceTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get storeCheckoutReferenceRefused => '[Ţĥíš óŕðéŕ ŕéféŕéñçé ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~~~~~]';

  @override
  String get storeCheckoutNoteLabel => '[Ñóţé fóŕ ţĥé šţóŕé ~~~~~~~~]';

  @override
  String get storeCheckoutNoteRequired => '[Éñţéŕ à ñóţé fóŕ ţĥé šţóŕé. ~~~~~~~~~~~]';

  @override
  String storeCheckoutNoteTooLong(int max) {
    return '[Úšé àţ ɱóšţ $max çĥàŕàçţéŕš. ~~~~~~~~~~~~]';
  }

  @override
  String get storeCheckoutNoteRefused => '[Ţĥíš ñóţé fóŕ ţĥé šţóŕé ŵàš ñóţ àççéþţéð. ~~~~~~~~~~~~~~~~~]';
}
