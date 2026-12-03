part of 'settings_language_bloc.dart';

/// What the settings index asks for.
sealed class SettingsLanguageEvent {
  /// What the settings index asks for.
  const SettingsLanguageEvent();
}

/// The `english` row was tapped.
final class SettingsLanguageOpenEnglish extends SettingsLanguageEvent {
  /// The `english` row was tapped.
  const SettingsLanguageOpenEnglish();
}

/// The `german` row was tapped.
final class SettingsLanguageOpenGerman extends SettingsLanguageEvent {
  /// The `german` row was tapped.
  const SettingsLanguageOpenGerman();
}
