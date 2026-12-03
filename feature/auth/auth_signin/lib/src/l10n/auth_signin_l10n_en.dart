// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'auth_signin_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AuthSignInL10nEn extends AuthSignInL10n {
  AuthSignInL10nEn([String locale = 'en']) : super(locale);

  @override
  String get authSignInTitle => 'Sign in';

  @override
  String get authSignInIntro => 'Use your Mini Client account.';

  @override
  String get authSignInReasonFavourites => 'Sign in to keep your favourites.';

  @override
  String get authSignInReasonReadingLists => 'Sign in to save your reading lists.';

  @override
  String get authSignInReasonCart => 'Sign in to use your cart.';

  @override
  String get authSignInReasonTriviaResults => 'Sign in to keep your trivia results.';

  @override
  String get authSignInReasonAppearanceSync => 'Sign in to sync your appearance across devices.';

  @override
  String get authSignInEmailLabel => 'Email';

  @override
  String get authSignInPasswordLabel => 'Password';

  @override
  String get authSignInEmailRequired => 'Enter your email address.';

  @override
  String get authSignInEmailInvalid => 'Enter a valid email address.';

  @override
  String get authSignInPasswordRequired => 'Enter your password.';

  @override
  String get authSignInSubmit => 'Sign in';

  @override
  String get authSignInBusy => 'Signing in';

  @override
  String get authSignInTryAgain => 'Try again';

  @override
  String get authSignInNotNow => 'Not now';

  @override
  String get authSignInInvalidCredentials => 'The email or password is wrong.';

  @override
  String authSignInFailed(String reason) {
    return 'Could not sign in. $reason';
  }

  @override
  String get authSignInDemoTitle => 'Use a demo account';

  @override
  String get authSignInDemoHint => 'Fills in the form with a test account.';

  @override
  String authSignInDemoAccount(String name, String email) {
    return '$name ($email)';
  }
}

/// The translations for English (`en_XA`).
class AuthSignInL10nEnXa extends AuthSignInL10nEn {
  AuthSignInL10nEnXa(): super('en_XA');

  @override
  String get authSignInTitle => '[Šíĝñ íñ ~~~]';

  @override
  String get authSignInIntro => '[Úšé ýóúŕ ɱíñí Çļíéñţ àççóúñţ. ~~~~~~~~~~~~]';

  @override
  String get authSignInReasonFavourites => '[Šíĝñ íñ ţó ķééþ ýóúŕ ƒàvóúŕíţéš. ~~~~~~~~~~~~~]';

  @override
  String get authSignInReasonReadingLists => '[Šíĝñ íñ ţó šàvé ýóúŕ ŕéàðíñĝ ļíšţš. ~~~~~~~~~~~~~~]';

  @override
  String get authSignInReasonCart => '[Šíĝñ íñ ţó úšé ýóúŕ çàŕţ. ~~~~~~~~~~]';

  @override
  String get authSignInReasonTriviaResults => '[Šíĝñ íñ ţó ķééþ ýóúŕ ţŕívíà ŕéšúļţš. ~~~~~~~~~~~~~~]';

  @override
  String get authSignInReasonAppearanceSync => '[Šíĝñ íñ ţó šýñç ýóúŕ àþþéàŕàñçé àçŕóšš ðévíçéš. ~~~~~~~~~~~~~~~~~~~]';

  @override
  String get authSignInEmailLabel => '[Éɱàíļ ~~]';

  @override
  String get authSignInPasswordLabel => '[Þàššŵóŕð ~~~]';

  @override
  String get authSignInEmailRequired => '[Éñţéŕ ýóúŕ éɱàíļ àððŕéšš. ~~~~~~~~~~]';

  @override
  String get authSignInEmailInvalid => '[Éñţéŕ à vàļíð éɱàíļ àððŕéšš. ~~~~~~~~~~~]';

  @override
  String get authSignInPasswordRequired => '[Éñţéŕ ýóúŕ þàššŵóŕð. ~~~~~~~~]';

  @override
  String get authSignInSubmit => '[Šíĝñ íñ ~~~]';

  @override
  String get authSignInBusy => '[Šíĝñíñĝ íñ ~~~~]';

  @override
  String get authSignInTryAgain => '[Ţŕý àĝàíñ ~~~~]';

  @override
  String get authSignInNotNow => '[Ñóţ ñóŵ ~~~]';

  @override
  String get authSignInInvalidCredentials => '[Ţĥé éɱàíļ óŕ þàššŵóŕð íš ŵŕóñĝ. ~~~~~~~~~~~~]';

  @override
  String authSignInFailed(String reason) {
    return '[Çóúļð ñóţ šíĝñ íñ. $reason ~~~~~~~~]';
  }

  @override
  String get authSignInDemoTitle => '[Úšé à ðéɱó àççóúñţ ~~~~~~~]';

  @override
  String get authSignInDemoHint => '[Ƒíļļš íñ ţĥé ƒóŕɱ ŵíţĥ à ţéšţ àççóúñţ. ~~~~~~~~~~~~~~~]';

  @override
  String authSignInDemoAccount(String name, String email) {
    return '[$name ($email) ~~~]';
  }
}
