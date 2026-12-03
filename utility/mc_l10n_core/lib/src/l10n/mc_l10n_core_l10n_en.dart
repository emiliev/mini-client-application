// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'mc_l10n_core_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class McL10nCoreL10nEn extends McL10nCoreL10n {
  McL10nCoreL10nEn([String locale = 'en']) : super(locale);

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonClose => 'Close';

  @override
  String get errorGeneric => 'Something went wrong.';

  @override
  String get errorNetwork => 'No connection. Check your network and try again.';

  @override
  String get errorTimeout => 'The request took too long. Please try again.';

  @override
  String get errorServer => 'The server had a problem. Please try again later.';
}

/// The translations for English (`en_XA`).
class McL10nCoreL10nEnXa extends McL10nCoreL10nEn {
  McL10nCoreL10nEnXa(): super('en_XA');

  @override
  String get commonOk => '[Ōķ ~~]';

  @override
  String get commonCancel => '[Çàñçéļ ~~~]';

  @override
  String get commonRetry => '[Ŕéţŕý ~~]';

  @override
  String get commonClose => '[Çļóšé ~~]';

  @override
  String get errorGeneric => '[Šóɱéţĥíñĝ ŵéñţ ŵŕóñĝ. ~~~~~~~~]';

  @override
  String get errorNetwork => '[Ñó çóññéçţíóñ. Çĥéçķ ýóúŕ ñéţŵóŕķ àñð ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~]';

  @override
  String get errorTimeout => '[Ţĥé ŕéqúéšţ ţóóķ ţóó ļóñĝ. Þļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~]';

  @override
  String get errorServer => '[Ţĥé šéŕvéŕ ĥàð à þŕóþļéɱ. Þļéàšé ţŕý àĝàíñ ļàţéŕ. ~~~~~~~~~~~~~~~~~~]';
}
