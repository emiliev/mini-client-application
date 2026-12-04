import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_contact/src/domain/model/ticket_id.dart';
import 'package:help_contact/src/l10n/help_contact_l10n.dart';
import 'package:help_contact/src/presentation/bloc/help_contact_bloc.dart';
import 'package:help_contact/src/presentation/form/help_contact_form.dart';
import 'package:help_contact/src/presentation/widget/messages.dart';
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
    ValueKey<String>('help_contact.step.$step');

/// The key of the review's saving indicator, for tests.
const savingKey = ValueKey<String>('help_contact.saving');

/// The key of the review's failed-save message, for tests.
const saveErrorKey = ValueKey<String>('help_contact.save.error');

/// The key of the Close button of the session-ended page, for tests.
const closeKey = ValueKey<String>('help_contact.close');

/// One page of the wizard: the fields of step [step], or the review. Every
/// step page shares the flow's bloc, so the page provides it with
/// `BlocProvider.value`; the flow's container closes it.
class HelpContactStepPage extends StatelessWidget {
  const HelpContactStepPage({required this.step, super.key});

  /// The step this page shows, 0-based.
  final int step;

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    // The only DI lookup in UI code (R17).
    value: context.di<HelpContactBloc>(),
    child: _StepPageContent(step: step),
  );
}

class _StepPageContent extends StatelessWidget {
  const _StepPageContent({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = HelpContactL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<HelpContactBloc, HelpContactState>(
      builder: (context, state) {
        final bloc = context.read<HelpContactBloc>();
        final saving = switch (state) {
          HelpContactEditing(:final wizard) => wizard.isCompleting,
          _ => false,
        };
        return PopScope(
          // While the save runs the pages refuse to be popped, so the wizard
          // and the open pages never disagree.
          canPop: !saving,
          child: Scaffold(
            appBar: McAppBar(
              leading: const McFlowBackButton(),
              title: l10n.helpContactTitle,
            ),
            body: switch (state) {
              HelpContactOpening() => McLoading(
                semanticLabel: l10n.helpContactTitle,
              ),
              HelpContactSessionEnded() => Column(
                children: [
                  Expanded(
                    child: McEmptyView(
                      title: l10n.helpContactSessionEndedTitle,
                      message: l10n.helpContactSessionEndedMessage,
                    ),
                  ),
                  Padding(
                    padding: McInsets.screen,
                    child: McButton(
                      key: closeKey,
                      label: core.commonClose,
                      onPressed: () => bloc.add(const HelpContactEvent.close()),
                      expand: true,
                    ),
                  ),
                ],
              ),
              HelpContactEditing(:final wizard) => _StepBody(
                step: step,
                wizard: wizard,
              ),
            },
            bottomNavigationBar: switch (state) {
              HelpContactEditing(:final wizard) => _StepBar(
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
  final WizardState<TicketId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = HelpContactL10n.of(context);
    final bloc = context.read<HelpContactBloc>();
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
            field: form.fieldOf<String>(HelpContactFields.subject),
            label: l10n.helpContactSubjectLabel,
            onChanged: (v) => bloc.add(
              HelpContactEvent.fieldChanged(HelpContactFields.subject, v),
            ),
            onTouched: () => bloc.add(
              const HelpContactEvent.touched(HelpContactFields.subject),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(HelpContactFields.subject, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        1 => [
          McFormTextField(
            field: form.fieldOf<String>(HelpContactFields.message),
            label: l10n.helpContactMessageLabel,
            onChanged: (v) => bloc.add(
              HelpContactEvent.fieldChanged(HelpContactFields.message, v),
            ),
            onTouched: () => bloc.add(
              const HelpContactEvent.touched(HelpContactFields.message),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(HelpContactFields.message, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        2 => [
          Text(
            '${l10n.helpContactSubjectLabel}: ${form.fieldOf<String>(HelpContactFields.subject).value ?? ''}',
            key: const ValueKey<String>('help_contact.review.subject'),
          ),
          Text(
            '${l10n.helpContactMessageLabel}: ${form.fieldOf<String>(HelpContactFields.message).value ?? ''}',
            key: const ValueKey<String>('help_contact.review.message'),
          ),
          if (wizard.isCompleting)
            McLoading(key: savingKey, semanticLabel: l10n.helpContactSaving),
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
  final WizardState<TicketId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = HelpContactL10n.of(context);
    String stepLabel(int step, int total) => l10n.helpContactStep(step, total);
    final next = wizard.isLast ? l10n.helpContactCreate : l10n.helpContactNext;
    if (wizard.stepIndex != step) {
      return McWizardStepper(
        currentStep: step,
        stepCount: wizard.stepCount,
        stepLabel: stepLabel,
        backLabel: l10n.helpContactBack,
        nextLabel: l10n.helpContactNext,
        onBack: null,
        onNext: null,
      );
    }
    final bloc = context.read<HelpContactBloc>();
    return McWizardStepper.fromState(
      wizard,
      stepLabel: stepLabel,
      backLabel: l10n.helpContactBack,
      nextLabel: next,
      finishLabel: next,
      onBack: () => bloc.add(const HelpContactEvent.back()),
      onNext: () => bloc.add(
        wizard.isLast
            ? const HelpContactEvent.submit()
            : const HelpContactEvent.next(),
      ),
      onBlockedNext: () => bloc.add(const HelpContactEvent.blockedNext()),
      blockedHint: l10n.helpContactBlockedHint,
    );
  }
}
