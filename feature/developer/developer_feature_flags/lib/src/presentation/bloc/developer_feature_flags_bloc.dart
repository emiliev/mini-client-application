import 'package:bloc/bloc.dart';
import 'package:developer_feature_flags/src/navigator/developer_feature_flags_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'developer_feature_flags_event.dart';
part 'developer_feature_flags_state.dart';

/// The settings index's bloc: a tap on a row hands over to the app through
/// the navigator, which only blocs call (plan 01 §4.1).
@injectable
final class DeveloperFeatureFlagsBloc
    extends McBloc<DeveloperFeatureFlagsEvent, DeveloperFeatureFlagsState> {
  DeveloperFeatureFlagsBloc(this._navigator, Monitoring monitoring)
    : super(const DeveloperFeatureFlagsState(), monitoring: monitoring) {
    on<DeveloperFeatureFlagsEvent>(_onEvent);
  }

  final DeveloperFeatureFlagsNavigator _navigator;

  void _onEvent(
    DeveloperFeatureFlagsEvent event,
    Emitter<DeveloperFeatureFlagsState> emit,
  ) {
    switch (event) {
      case DeveloperFeatureFlagsOpenRemote():
        _navigator.openRemote();
      case DeveloperFeatureFlagsOpenOverrides():
        _navigator.openOverrides();
    }
  }
}
