// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_filter_picker/src/di/di_initializer.dart';
import 'package:comics_filter_picker/src/di/flow_scope.dart';
import 'package:comics_filter_picker/src/domain/model/filter_id.dart';
import 'package:comics_filter_picker/src/flow/comics_filter_picker_flow_state.dart';
import 'package:comics_filter_picker/src/l10n/comics_filter_picker_l10n.dart';
import 'package:comics_filter_picker/src/navigator/comics_filter_picker_navigator.dart';
import 'package:comics_filter_picker/src/presentation/page/comics_filter_picker_step_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): Multi-step filter picker; completes with a filter result (synthesised from the catalogue, resource comic_filters).
///
/// Immutable after creation: the flow reads its arguments once, when its
/// scope opens.
class ComicsFilterPickerFlow extends StatelessWidget {
  const ComicsFilterPickerFlow({
    required this.navigator,
    required this.onComplete,
    super.key,
  });

  final ComicsFilterPickerNavigator navigator;

  /// The flow's result. Called at most once.
  final ValueChanged<FilterId?> onComplete;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<ComicsFilterPickerFlowState>(
        flowInitializer: const ComicsFilterPickerDIInitializer(),
        rootImports: comicsFilterPickerRootImports,
        provide: (scope) =>
            scope.registerSingleton<ComicsFilterPickerNavigator>(navigator),
        localizationsDelegates: const [ComicsFilterPickerL10n.delegate],
        state: const ComicsFilterPickerFlowState(),
        onComplete: (result) => onComplete(result as FilterId?),
        onGeneratePages: (state) => [
          const McFlowPage(
            name: 'name',
            child: ComicsFilterPickerStepPage(step: 0),
          ),
          if (state.step >= 1)
            const McFlowPage(
              name: 'format',
              child: ComicsFilterPickerStepPage(step: 1),
            ),
          if (state.step >= 2)
            const McFlowPage(
              name: 'review',
              child: ComicsFilterPickerStepPage(step: 2),
            ),
        ],
      );
}
