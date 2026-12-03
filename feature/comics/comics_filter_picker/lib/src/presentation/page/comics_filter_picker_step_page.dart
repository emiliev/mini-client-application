import 'package:comics_filter_picker/src/domain/model/filter_id.dart';
import 'package:comics_filter_picker/src/l10n/comics_filter_picker_l10n.dart';
import 'package:comics_filter_picker/src/presentation/bloc/comics_filter_picker_bloc.dart';
import 'package:comics_filter_picker/src/presentation/form/comics_filter_picker_form.dart';
import 'package:comics_filter_picker/src/presentation/widget/messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_forms/mc_ds_forms.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_forms/mc_forms.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// The key of the body of step [step] (0-based), for tests.
ValueKey<String> stepBodyKey(int step) =>
    ValueKey<String>('comics_filter_picker.step.$step');

/// The key of the review's saving indicator, for tests.
const savingKey = ValueKey<String>('comics_filter_picker.saving');

/// The key of the review's failed-save message, for tests.
const saveErrorKey = ValueKey<String>('comics_filter_picker.save.error');

/// The key of the Close button of the session-ended page, for tests.
const closeKey = ValueKey<String>('comics_filter_picker.close');

/// One page of the wizard: the fields of step [step], or the review. Every
/// step page shares the flow's bloc, so the page provides it with
/// `BlocProvider.value`; the flow's container closes it.
class ComicsFilterPickerStepPage extends StatelessWidget {
  const ComicsFilterPickerStepPage({required this.step, super.key});

  /// The step this page shows, 0-based.
  final int step;

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    // The only DI lookup in UI code (R17).
    value: context.di<ComicsFilterPickerBloc>(),
    child: _StepPageContent(step: step),
  );
}

class _StepPageContent extends StatelessWidget {
  const _StepPageContent({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsFilterPickerL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<ComicsFilterPickerBloc, ComicsFilterPickerState>(
      builder: (context, state) {
        final bloc = context.read<ComicsFilterPickerBloc>();
        final saving = switch (state) {
          ComicsFilterPickerEditing(:final wizard) => wizard.isCompleting,
          _ => false,
        };
        return PopScope(
          // While the save runs the pages refuse to be popped, so the wizard
          // and the open pages never disagree.
          canPop: !saving,
          child: Scaffold(
            appBar: McAppBar(
              leading: const McFlowBackButton(),
              title: l10n.comicsFilterPickerTitle,
            ),
            body: switch (state) {
              ComicsFilterPickerOpening() => McLoading(
                semanticLabel: l10n.comicsFilterPickerTitle,
              ),
              ComicsFilterPickerSessionEnded() => Column(
                children: [
                  Expanded(
                    child: McEmptyView(
                      title: l10n.comicsFilterPickerSessionEndedTitle,
                      message: l10n.comicsFilterPickerSessionEndedMessage,
                    ),
                  ),
                  Padding(
                    padding: McInsets.screen,
                    child: McButton(
                      key: closeKey,
                      label: core.commonClose,
                      onPressed: () =>
                          bloc.add(const ComicsFilterPickerEvent.close()),
                      expand: true,
                    ),
                  ),
                ],
              ),
              ComicsFilterPickerEditing(:final wizard) => _StepBody(
                step: step,
                wizard: wizard,
              ),
            },
            bottomNavigationBar: switch (state) {
              ComicsFilterPickerEditing(:final wizard) => _StepBar(
                step: step,
                wizard: wizard,
              ),
              _ => null,
            },
          ),
        );
      },
    );
  }
}

class _StepBody extends StatelessWidget {
  const _StepBody({required this.step, required this.wizard});

  final int step;
  final WizardState<FilterId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsFilterPickerL10n.of(context);
    final bloc = context.read<ComicsFilterPickerBloc>();
    final form = wizard.form;
    final core = McL10nCoreL10n.of(context);
    final failure = wizard.failure;
    return ListView(
      key: stepBodyKey(step),
      padding: McInsets.screen,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: switch (step) {
        0 => [
          McFormTextField(
            field: form.fieldOf<String>(ComicsFilterPickerFields.name),
            label: l10n.comicsFilterPickerNameLabel,
            onChanged: (v) => bloc.add(
              ComicsFilterPickerEvent.fieldChanged(
                ComicsFilterPickerFields.name,
                v,
              ),
            ),
            onTouched: () => bloc.add(
              const ComicsFilterPickerEvent.touched(
                ComicsFilterPickerFields.name,
              ),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(ComicsFilterPickerFields.name, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        1 => [
          McFormTextField(
            field: form.fieldOf<String>(ComicsFilterPickerFields.format),
            label: l10n.comicsFilterPickerFormatLabel,
            onChanged: (v) => bloc.add(
              ComicsFilterPickerEvent.fieldChanged(
                ComicsFilterPickerFields.format,
                v,
              ),
            ),
            onTouched: () => bloc.add(
              const ComicsFilterPickerEvent.touched(
                ComicsFilterPickerFields.format,
              ),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(ComicsFilterPickerFields.format, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        2 => [
          Text(
            '${l10n.comicsFilterPickerNameLabel}: ${form.fieldOf<String>(ComicsFilterPickerFields.name).value ?? ''}',
            key: const ValueKey<String>('comics_filter_picker.review.name'),
          ),
          Text(
            '${l10n.comicsFilterPickerFormatLabel}: ${form.fieldOf<String>(ComicsFilterPickerFields.format).value ?? ''}',
            key: const ValueKey<String>('comics_filter_picker.review.format'),
          ),
          if (wizard.isCompleting)
            McLoading(
              key: savingKey,
              semanticLabel: l10n.comicsFilterPickerSaving,
            ),
          if (failure != null)
            Text(failureMessage(failure, core), key: saveErrorKey),
        ],
        _ => const [],
      },
    );
  }
}

/// The step bar at the foot of each step page: "Step n of N", Back, and Next
/// (Create on the last step). Bound to the wizard only on the page of the
/// wizard's current step; a page below it shows its own step with both
/// buttons off.
class _StepBar extends StatelessWidget {
  const _StepBar({required this.step, required this.wizard});

  final int step;
  final WizardState<FilterId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsFilterPickerL10n.of(context);
    String stepLabel(int step, int total) =>
        l10n.comicsFilterPickerStep(step, total);
    final next = wizard.isLast
        ? l10n.comicsFilterPickerCreate
        : l10n.comicsFilterPickerNext;
    if (wizard.stepIndex != step) {
      return McWizardStepper(
        currentStep: step,
        stepCount: wizard.stepCount,
        stepLabel: stepLabel,
        backLabel: l10n.comicsFilterPickerBack,
        nextLabel: l10n.comicsFilterPickerNext,
        onBack: null,
        onNext: null,
      );
    }
    final bloc = context.read<ComicsFilterPickerBloc>();
    return McWizardStepper.fromState(
      wizard,
      stepLabel: stepLabel,
      backLabel: l10n.comicsFilterPickerBack,
      nextLabel: next,
      finishLabel: next,
      onBack: () => bloc.add(const ComicsFilterPickerEvent.back()),
      onNext: () => bloc.add(
        wizard.isLast
            ? const ComicsFilterPickerEvent.submit()
            : const ComicsFilterPickerEvent.next(),
      ),
      onBlockedNext: () =>
          bloc.add(const ComicsFilterPickerEvent.blockedNext()),
      blockedHint: l10n.comicsFilterPickerBlockedHint,
    );
  }
}
