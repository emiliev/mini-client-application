import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_language/src/navigator/settings_language_navigator.dart';

part 'settings_language_event.dart';
part 'settings_language_state.dart';

/// The settings index's bloc: a tap on a row hands over to the app through
/// the navigator, which only blocs call (plan 01 §4.1).
@injectable
final class SettingsLanguageBloc
    extends McBloc<SettingsLanguageEvent, SettingsLanguageState> {
  SettingsLanguageBloc(this._navigator, Monitoring monitoring)
    : super(const SettingsLanguageState(), monitoring: monitoring) {
    on<SettingsLanguageEvent>(_onEvent);
  }

  final SettingsLanguageNavigator _navigator;

  void _onEvent(
    SettingsLanguageEvent event,
    Emitter<SettingsLanguageState> emit,
  ) {
    switch (event) {
      case SettingsLanguageOpenEnglish():
        _navigator.openEnglish();
      case SettingsLanguageOpenGerman():
        _navigator.openGerman();
    }
  }
}
