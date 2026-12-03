// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_appearance_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SettingsAppearanceL10nDe extends SettingsAppearanceL10n {
  SettingsAppearanceL10nDe([String locale = 'de']) : super(locale);

  @override
  String get settingsAppearanceTitle => 'Darstellung';

  @override
  String get settingsAppearanceThemeHeader => 'Design';

  @override
  String get settingsAppearanceThemeSystem => 'System';

  @override
  String get settingsAppearanceThemeLight => 'Hell';

  @override
  String get settingsAppearanceThemeDark => 'Dunkel';

  @override
  String get settingsAppearanceDensityHeader => 'Dichte';

  @override
  String get settingsAppearanceDensityComfortable => 'Komfortabel';

  @override
  String get settingsAppearanceDensityCompact => 'Kompakt';

  @override
  String get settingsAppearanceReduceMotion => 'Bewegung reduzieren';

  @override
  String get settingsAppearanceReduceMotionHint => 'Schaltet die Animationen der App aus.';

  @override
  String get settingsAppearanceSyncLocal => 'Auf diesem Gerät gespeichert.';

  @override
  String get settingsAppearanceSyncPending => 'Wird mit deinem Konto synchronisiert …';

  @override
  String get settingsAppearanceSyncSynced => 'Mit deinem Konto synchronisiert.';

  @override
  String get settingsAppearanceSyncOffline => 'Nicht synchronisiert. Deine Auswahl bleibt auf diesem Gerät.';

  @override
  String get settingsAppearanceSyncConflictResolved => 'Synchronisiert. Eine Änderung von einem anderen Gerät wurde ebenfalls übernommen.';

  @override
  String get settingsAppearanceSyncAcrossDevices => 'Auf allen Geräten synchronisieren';

  @override
  String get settingsAppearanceSigningIn => 'Warte auf deine Anmeldung.';

  @override
  String get settingsAppearanceAbout => 'Über Designs';

  @override
  String get settingsAppearanceAboutSystem => 'System folgt deinem Gerät: Die App ist dunkel, wenn dein Gerät es ist.';

  @override
  String get settingsAppearanceAboutLightDark => 'Hell und Dunkel halten die App in einem Aussehen, egal was dein Gerät tut.';

  @override
  String get settingsAppearanceAboutDensity => 'Kompakt zeigt mehr auf dem Bildschirm, mit engeren Abständen.';

  @override
  String get settingsAppearanceAboutReduceMotion => 'Bewegung reduzieren schaltet die Animationen der App aus, etwa das Einzeichnen von Diagrammen. Die Einstellung deines Geräts gilt weiterhin.';

  @override
  String get settingsAppearanceAboutSync => 'Angemeldet folgt dir deine Auswahl auf jedes Gerät. Abgemeldet bleibt sie auf diesem.';

  @override
  String get settingsAppearanceReset => 'Auf Standard zurücksetzen';

  @override
  String get settingsAppearanceResetTitle => 'Darstellung zurücksetzen?';

  @override
  String get settingsAppearanceResetMessage => 'Die App kehrt zu System, Komfortabel und ausgeschaltetem Bewegung reduzieren zurück.';

  @override
  String get settingsAppearanceResetConfirm => 'Zurücksetzen';

  @override
  String get settingsAppearanceSaveFailedTitle => 'Nicht gespeichert';

  @override
  String get settingsAppearanceSaveFailed => 'Deine Auswahl gilt jetzt, aber dieses Gerät konnte sie nicht speichern.';
}
