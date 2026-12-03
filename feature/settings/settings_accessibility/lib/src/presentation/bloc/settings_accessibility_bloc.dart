import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_appearance/mc_appearance.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'settings_accessibility_event.dart';
part 'settings_accessibility_state.dart';

/// The settings page's bloc: shows the app-wide appearance
/// (`AppearanceSettings`, ADR-0013) and changes it. It holds no copy of its
/// own: every state is the appearance's snapshot, so a change made anywhere
/// shows here at once. A choice equal to the current value does nothing.
@injectable
final class SettingsAccessibilityBloc
    extends McBloc<SettingsAccessibilityEvent, SettingsAccessibilityState> {
  SettingsAccessibilityBloc(this._appearance, Monitoring monitoring)
    : super(const SettingsAccessibilityLoading(), monitoring: monitoring) {
    on<SettingsAccessibilityEvent>(_onEvent);
  }

  final AppearanceSettings _appearance;

  StreamSubscription<AppearanceSnapshot>? _changes;

  void _onEvent(
    SettingsAccessibilityEvent event,
    Emitter<SettingsAccessibilityState> emit,
  ) {
    switch (event) {
      case SettingsAccessibilityLoad():
        _changes ??= _appearance.changes.listen((_) {
          // Not after the page was left: a closed bloc takes no events.
          if (!isClosed) {
            add(const SettingsAccessibilityChanged());
          }
        });
        _show(emit);
      case SettingsAccessibilityChanged():
        _show(emit);
      case SettingsAccessibilitySetDensity(:final density):
        if (_appearance.snapshot.preferences.density != density) {
          unawaited(_appearance.change(density: density));
        }
        _show(emit);
      case SettingsAccessibilitySetReduceMotion(:final on):
        if (_appearance.snapshot.preferences.reduceMotion != on) {
          unawaited(_appearance.change(reduceMotion: on));
        }
        _show(emit);
    }
  }

  void _show(Emitter<SettingsAccessibilityState> emit) =>
      emit(SettingsAccessibilityReady(_appearance.snapshot.preferences));

  @override
  Future<void> close() {
    // Not awaited: a cancel future is made in the root zone and never
    // completes under a widget test's fake async (F-0052 trap 1).
    unawaited(_changes?.cancel());
    return super.close();
  }
}
