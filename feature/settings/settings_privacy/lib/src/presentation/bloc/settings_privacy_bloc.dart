import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_privacy/src/navigator/settings_privacy_navigator.dart';

part 'settings_privacy_event.dart';
part 'settings_privacy_state.dart';

/// The settings index's bloc: a tap on a row hands over to the app through
/// the navigator, which only blocs call (plan 01 §4.1).
@injectable
final class SettingsPrivacyBloc
    extends McBloc<SettingsPrivacyEvent, SettingsPrivacyState> {
  SettingsPrivacyBloc(this._navigator, Monitoring monitoring)
    : super(const SettingsPrivacyState(), monitoring: monitoring) {
    on<SettingsPrivacyEvent>(_onEvent);
  }

  final SettingsPrivacyNavigator _navigator;

  void _onEvent(
    SettingsPrivacyEvent event,
    Emitter<SettingsPrivacyState> emit,
  ) {
    switch (event) {
      case SettingsPrivacyOpenConsent():
        _navigator.openConsent();
      case SettingsPrivacyOpenExport():
        _navigator.openExport();
      case SettingsPrivacyOpenDeletion():
        _navigator.openDeletion();
    }
  }
}
