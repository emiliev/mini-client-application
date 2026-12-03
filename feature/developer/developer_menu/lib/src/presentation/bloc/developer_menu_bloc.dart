import 'package:bloc/bloc.dart';
import 'package:developer_menu/src/navigator/developer_menu_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

part 'developer_menu_event.dart';
part 'developer_menu_state.dart';

/// The settings index's bloc: a tap on a row hands over to the app through
/// the navigator, which only blocs call (plan 01 §4.1).
@injectable
final class DeveloperMenuBloc
    extends McBloc<DeveloperMenuEvent, DeveloperMenuState> {
  DeveloperMenuBloc(this._navigator, Monitoring monitoring)
    : super(const DeveloperMenuState(), monitoring: monitoring) {
    on<DeveloperMenuEvent>(_onEvent);
  }

  final DeveloperMenuNavigator _navigator;

  void _onEvent(DeveloperMenuEvent event, Emitter<DeveloperMenuState> emit) {
    switch (event) {
      case DeveloperMenuOpenLatency():
        _navigator.openLatency();
      case DeveloperMenuOpenFailures():
        _navigator.openFailures();
      case DeveloperMenuOpenScenarios():
        _navigator.openScenarios();
    }
  }
}
