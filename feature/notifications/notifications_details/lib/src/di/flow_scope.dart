import 'package:dio/dio.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_event_bus/mc_event_bus.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_session/mc_session.dart';

/// The root services this flow's container forwards (R17): the parameter
/// types of every injectable constructor and `@factoryMethod` in the package,
/// minus what the package registers itself and what the flow provides
/// (`FeatureFlowController`, the navigator).
///
/// Written by `mcgen wire` from the package's injectable declarations
/// (T-0074); the comment above the list is yours, the list is not.
/// `test/flow_scope_test.dart` opens the flow over the production-shaped
/// test root and resolves every registration, so a missing import fails a
/// test, not the app.
const List<RootImport<Object>> notificationsDetailsRootImports = [
  RootImport<Dio>(),
  RootImport<EventBus>(),
  RootImport<Monitoring>(),
  RootImport<SessionReader>(),
];
