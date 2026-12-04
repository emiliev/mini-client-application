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
import 'package:store_checkout/src/domain/model/purchase_id.dart';
import 'package:store_checkout/src/l10n/store_checkout_l10n.dart';
import 'package:store_checkout/src/presentation/bloc/store_checkout_bloc.dart';
import 'package:store_checkout/src/presentation/form/store_checkout_form.dart';
import 'package:store_checkout/src/presentation/widget/messages.dart';

/// The key of the body of step [step] (0-based), for tests.
ValueKey<String> stepBodyKey(int step) =>
    ValueKey<String>('store_checkout.step.$step');

/// The key of the review's saving indicator, for tests.
const savingKey = ValueKey<String>('store_checkout.saving');

/// The key of the review's failed-save message, for tests.
const saveErrorKey = ValueKey<String>('store_checkout.save.error');

/// The key of the Close button of the session-ended page, for tests.
const closeKey = ValueKey<String>('store_checkout.close');

/// One page of the wizard: the fields of step [step], or the review. Every
/// step page shares the flow's bloc, so the page provides it with
/// `BlocProvider.value`; the flow's container closes it.
class StoreCheckoutStepPage extends StatelessWidget {
  const StoreCheckoutStepPage({required this.step, super.key});

  /// The step this page shows, 0-based.
  final int step;

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    // The only DI lookup in UI code (R17).
    value: context.di<StoreCheckoutBloc>(),
    child: _StepPageContent(step: step),
  );
}

class _StepPageContent extends StatelessWidget {
  const _StepPageContent({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = StoreCheckoutL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<StoreCheckoutBloc, StoreCheckoutState>(
      builder: (context, state) {
        final bloc = context.read<StoreCheckoutBloc>();
        final saving = switch (state) {
          StoreCheckoutEditing(:final wizard) => wizard.isCompleting,
          _ => false,
        };
        return PopScope(
          // While the save runs the pages refuse to be popped, so the wizard
          // and the open pages never disagree.
          canPop: !saving,
          child: Scaffold(
            appBar: McAppBar(
              leading: const McFlowBackButton(),
              title: l10n.storeCheckoutTitle,
            ),
            body: switch (state) {
              StoreCheckoutOpening() => McLoading(
                semanticLabel: l10n.storeCheckoutTitle,
              ),
              StoreCheckoutSessionEnded() => Column(
                children: [
                  Expanded(
                    child: McEmptyView(
                      title: l10n.storeCheckoutSessionEndedTitle,
                      message: l10n.storeCheckoutSessionEndedMessage,
                    ),
                  ),
                  Padding(
                    padding: McInsets.screen,
                    child: McButton(
                      key: closeKey,
                      label: core.commonClose,
                      onPressed: () =>
                          bloc.add(const StoreCheckoutEvent.close()),
                      expand: true,
                    ),
                  ),
                ],
              ),
              StoreCheckoutEditing(:final wizard) => _StepBody(
                step: step,
                wizard: wizard,
              ),
            },
            bottomNavigationBar: switch (state) {
              StoreCheckoutEditing(:final wizard) => _StepBar(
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
  final WizardState<PurchaseId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = StoreCheckoutL10n.of(context);
    final bloc = context.read<StoreCheckoutBloc>();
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
            field: form.fieldOf<String>(StoreCheckoutFields.reference),
            label: l10n.storeCheckoutReferenceLabel,
            onChanged: (v) => bloc.add(
              StoreCheckoutEvent.fieldChanged(StoreCheckoutFields.reference, v),
            ),
            onTouched: () => bloc.add(
              const StoreCheckoutEvent.touched(StoreCheckoutFields.reference),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(StoreCheckoutFields.reference, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        1 => [
          McFormTextField(
            field: form.fieldOf<String>(StoreCheckoutFields.note),
            label: l10n.storeCheckoutNoteLabel,
            onChanged: (v) => bloc.add(
              StoreCheckoutEvent.fieldChanged(StoreCheckoutFields.note, v),
            ),
            onTouched: () => bloc.add(
              const StoreCheckoutEvent.touched(StoreCheckoutFields.note),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(StoreCheckoutFields.note, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        2 => [
          Text(
            '${l10n.storeCheckoutReferenceLabel}: ${form.fieldOf<String>(StoreCheckoutFields.reference).value ?? ''}',
            key: const ValueKey<String>('store_checkout.review.reference'),
          ),
          Text(
            '${l10n.storeCheckoutNoteLabel}: ${form.fieldOf<String>(StoreCheckoutFields.note).value ?? ''}',
            key: const ValueKey<String>('store_checkout.review.note'),
          ),
          if (wizard.isCompleting)
            McLoading(key: savingKey, semanticLabel: l10n.storeCheckoutSaving),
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
  final WizardState<PurchaseId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = StoreCheckoutL10n.of(context);
    String stepLabel(int step, int total) =>
        l10n.storeCheckoutStep(step, total);
    final next = wizard.isLast
        ? l10n.storeCheckoutCreate
        : l10n.storeCheckoutNext;
    if (wizard.stepIndex != step) {
      return McWizardStepper(
        currentStep: step,
        stepCount: wizard.stepCount,
        stepLabel: stepLabel,
        backLabel: l10n.storeCheckoutBack,
        nextLabel: l10n.storeCheckoutNext,
        onBack: null,
        onNext: null,
      );
    }
    final bloc = context.read<StoreCheckoutBloc>();
    return McWizardStepper.fromState(
      wizard,
      stepLabel: stepLabel,
      backLabel: l10n.storeCheckoutBack,
      nextLabel: next,
      finishLabel: next,
      onBack: () => bloc.add(const StoreCheckoutEvent.back()),
      onNext: () => bloc.add(
        wizard.isLast
            ? const StoreCheckoutEvent.submit()
            : const StoreCheckoutEvent.next(),
      ),
      onBlockedNext: () => bloc.add(const StoreCheckoutEvent.blockedNext()),
      blockedHint: l10n.storeCheckoutBlockedHint,
    );
  }
}
