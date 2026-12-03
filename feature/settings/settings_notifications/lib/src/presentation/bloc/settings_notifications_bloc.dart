import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:settings_notifications/src/navigator/settings_notifications_navigator.dart';

part 'settings_notifications_event.dart';
part 'settings_notifications_state.dart';

/// The settings index's bloc: a tap on a row hands over to the app through
/// the navigator, which only blocs call (plan 01 §4.1).
@injectable
final class SettingsNotificationsBloc
    extends McBloc<SettingsNotificationsEvent, SettingsNotificationsState> {
  SettingsNotificationsBloc(this._navigator, Monitoring monitoring)
    : super(const SettingsNotificationsState(), monitoring: monitoring) {
    on<SettingsNotificationsEvent>(_onEvent);
  }

  final SettingsNotificationsNavigator _navigator;

  void _onEvent(
    SettingsNotificationsEvent event,
    Emitter<SettingsNotificationsState> emit,
  ) {
    switch (event) {
      case SettingsNotificationsOpenNewIssues():
        _navigator.openNewIssues();
      case SettingsNotificationsOpenEvents():
        _navigator.openEvents();
      case SettingsNotificationsOpenQuietHours():
        _navigator.openQuietHours();
    }
  }
}
