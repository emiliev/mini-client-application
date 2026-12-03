// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'auth_signin_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AuthSignInL10nDe extends AuthSignInL10n {
  AuthSignInL10nDe([String locale = 'de']) : super(locale);

  @override
  String get authSignInTitle => 'Anmelden';

  @override
  String get authSignInIntro => 'Nutze dein Mini-Client-Konto.';

  @override
  String get authSignInReasonFavourites => 'Melde dich an, um deine Favoriten zu behalten.';

  @override
  String get authSignInReasonReadingLists => 'Melde dich an, um deine Leselisten zu speichern.';

  @override
  String get authSignInReasonCart => 'Melde dich an, um deinen Warenkorb zu nutzen.';

  @override
  String get authSignInReasonTriviaResults => 'Melde dich an, um deine Quizergebnisse zu behalten.';

  @override
  String get authSignInReasonAppearanceSync => 'Melde dich an, um dein Erscheinungsbild auf allen Geräten zu synchronisieren.';

  @override
  String get authSignInEmailLabel => 'E-Mail';

  @override
  String get authSignInPasswordLabel => 'Passwort';

  @override
  String get authSignInEmailRequired => 'Gib deine E-Mail-Adresse ein.';

  @override
  String get authSignInEmailInvalid => 'Gib eine gültige E-Mail-Adresse ein.';

  @override
  String get authSignInPasswordRequired => 'Gib dein Passwort ein.';

  @override
  String get authSignInSubmit => 'Anmelden';

  @override
  String get authSignInBusy => 'Anmeldung läuft';

  @override
  String get authSignInTryAgain => 'Erneut versuchen';

  @override
  String get authSignInNotNow => 'Jetzt nicht';

  @override
  String get authSignInInvalidCredentials => 'E-Mail oder Passwort ist falsch.';

  @override
  String authSignInFailed(String reason) {
    return 'Anmeldung nicht möglich. $reason';
  }

  @override
  String get authSignInDemoTitle => 'Demokonto verwenden';

  @override
  String get authSignInDemoHint => 'Füllt das Formular mit einem Testkonto aus.';

  @override
  String authSignInDemoAccount(String name, String email) {
    return '$name ($email)';
  }
}
