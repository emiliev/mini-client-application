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
import 'package:teams_builder/src/domain/model/team_id.dart';
import 'package:teams_builder/src/l10n/teams_builder_l10n.dart';
import 'package:teams_builder/src/presentation/bloc/teams_builder_bloc.dart';
import 'package:teams_builder/src/presentation/form/teams_builder_form.dart';
import 'package:teams_builder/src/presentation/widget/messages.dart';

/// The key of the body of step [step] (0-based), for tests.
ValueKey<String> stepBodyKey(int step) =>
    ValueKey<String>('teams_builder.step.$step');

/// The key of the review's saving indicator, for tests.
const savingKey = ValueKey<String>('teams_builder.saving');

/// The key of the review's failed-save message, for tests.
const saveErrorKey = ValueKey<String>('teams_builder.save.error');

/// The key of the Close button of the session-ended page, for tests.
const closeKey = ValueKey<String>('teams_builder.close');

/// One page of the wizard: the fields of step [step], or the review. Every
/// step page shares the flow's bloc, so the page provides it with
/// `BlocProvider.value`; the flow's container closes it.
class TeamsBuilderStepPage extends StatelessWidget {
  const TeamsBuilderStepPage({required this.step, super.key});

  /// The step this page shows, 0-based.
  final int step;

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    // The only DI lookup in UI code (R17).
    value: context.di<TeamsBuilderBloc>(),
    child: _StepPageContent(step: step),
  );
}

class _StepPageContent extends StatelessWidget {
  const _StepPageContent({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = TeamsBuilderL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<TeamsBuilderBloc, TeamsBuilderState>(
      builder: (context, state) {
        final bloc = context.read<TeamsBuilderBloc>();
        final saving = switch (state) {
          TeamsBuilderEditing(:final wizard) => wizard.isCompleting,
          _ => false,
        };
        return PopScope(
          // While the save runs the pages refuse to be popped, so the wizard
          // and the open pages never disagree.
          canPop: !saving,
          child: Scaffold(
            appBar: McAppBar(
              leading: const McFlowBackButton(),
              title: l10n.teamsBuilderTitle,
            ),
            body: switch (state) {
              TeamsBuilderOpening() => McLoading(
                semanticLabel: l10n.teamsBuilderTitle,
              ),
              TeamsBuilderSessionEnded() => Column(
                children: [
                  Expanded(
                    child: McEmptyView(
                      title: l10n.teamsBuilderSessionEndedTitle,
                      message: l10n.teamsBuilderSessionEndedMessage,
                    ),
                  ),
                  Padding(
                    padding: McInsets.screen,
                    child: McButton(
                      key: closeKey,
                      label: core.commonClose,
                      onPressed: () =>
                          bloc.add(const TeamsBuilderEvent.close()),
                      expand: true,
                    ),
                  ),
                ],
              ),
              TeamsBuilderEditing(:final wizard) => _StepBody(
                step: step,
                wizard: wizard,
              ),
            },
            bottomNavigationBar: switch (state) {
              TeamsBuilderEditing(:final wizard) => _StepBar(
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
  final WizardState<TeamId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = TeamsBuilderL10n.of(context);
    final bloc = context.read<TeamsBuilderBloc>();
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
            field: form.fieldOf<String>(TeamsBuilderFields.name),
            label: l10n.teamsBuilderNameLabel,
            onChanged: (v) => bloc.add(
              TeamsBuilderEvent.fieldChanged(TeamsBuilderFields.name, v),
            ),
            onTouched: () => bloc.add(
              const TeamsBuilderEvent.touched(TeamsBuilderFields.name),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(TeamsBuilderFields.name, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        1 => [
          McFormTextField(
            field: form.fieldOf<String>(TeamsBuilderFields.motto),
            label: l10n.teamsBuilderMottoLabel,
            onChanged: (v) => bloc.add(
              TeamsBuilderEvent.fieldChanged(TeamsBuilderFields.motto, v),
            ),
            onTouched: () => bloc.add(
              const TeamsBuilderEvent.touched(TeamsBuilderFields.motto),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(TeamsBuilderFields.motto, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        2 => [
          Text(
            '${l10n.teamsBuilderNameLabel}: ${form.fieldOf<String>(TeamsBuilderFields.name).value ?? ''}',
            key: const ValueKey<String>('teams_builder.review.name'),
          ),
          Text(
            '${l10n.teamsBuilderMottoLabel}: ${form.fieldOf<String>(TeamsBuilderFields.motto).value ?? ''}',
            key: const ValueKey<String>('teams_builder.review.motto'),
          ),
          if (wizard.isCompleting)
            McLoading(key: savingKey, semanticLabel: l10n.teamsBuilderSaving),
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
  final WizardState<TeamId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = TeamsBuilderL10n.of(context);
    String stepLabel(int step, int total) => l10n.teamsBuilderStep(step, total);
    final next = wizard.isLast
        ? l10n.teamsBuilderCreate
        : l10n.teamsBuilderNext;
    if (wizard.stepIndex != step) {
      return McWizardStepper(
        currentStep: step,
        stepCount: wizard.stepCount,
        stepLabel: stepLabel,
        backLabel: l10n.teamsBuilderBack,
        nextLabel: l10n.teamsBuilderNext,
        onBack: null,
        onNext: null,
      );
    }
    final bloc = context.read<TeamsBuilderBloc>();
    return McWizardStepper.fromState(
      wizard,
      stepLabel: stepLabel,
      backLabel: l10n.teamsBuilderBack,
      nextLabel: next,
      finishLabel: next,
      onBack: () => bloc.add(const TeamsBuilderEvent.back()),
      onNext: () => bloc.add(
        wizard.isLast
            ? const TeamsBuilderEvent.submit()
            : const TeamsBuilderEvent.next(),
      ),
      onBlockedNext: () => bloc.add(const TeamsBuilderEvent.blockedNext()),
      blockedHint: l10n.teamsBuilderBlockedHint,
    );
  }
}
