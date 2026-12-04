import 'package:community_review_compose/src/domain/model/review_id.dart';
import 'package:community_review_compose/src/l10n/community_review_compose_l10n.dart';
import 'package:community_review_compose/src/presentation/bloc/community_review_compose_bloc.dart';
import 'package:community_review_compose/src/presentation/form/community_review_compose_form.dart';
import 'package:community_review_compose/src/presentation/widget/messages.dart';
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
    ValueKey<String>('community_review_compose.step.$step');

/// The key of the review's saving indicator, for tests.
const savingKey = ValueKey<String>('community_review_compose.saving');

/// The key of the review's failed-save message, for tests.
const saveErrorKey = ValueKey<String>('community_review_compose.save.error');

/// The key of the Close button of the session-ended page, for tests.
const closeKey = ValueKey<String>('community_review_compose.close');

/// One page of the wizard: the fields of step [step], or the review. Every
/// step page shares the flow's bloc, so the page provides it with
/// `BlocProvider.value`; the flow's container closes it.
class CommunityReviewComposeStepPage extends StatelessWidget {
  const CommunityReviewComposeStepPage({required this.step, super.key});

  /// The step this page shows, 0-based.
  final int step;

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    // The only DI lookup in UI code (R17).
    value: context.di<CommunityReviewComposeBloc>(),
    child: _StepPageContent(step: step),
  );
}

class _StepPageContent extends StatelessWidget {
  const _StepPageContent({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityReviewComposeL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<CommunityReviewComposeBloc, CommunityReviewComposeState>(
      builder: (context, state) {
        final bloc = context.read<CommunityReviewComposeBloc>();
        final saving = switch (state) {
          CommunityReviewComposeEditing(:final wizard) => wizard.isCompleting,
          _ => false,
        };
        return PopScope(
          // While the save runs the pages refuse to be popped, so the wizard
          // and the open pages never disagree.
          canPop: !saving,
          child: Scaffold(
            appBar: McAppBar(
              leading: const McFlowBackButton(),
              title: l10n.communityReviewComposeTitle,
            ),
            body: switch (state) {
              CommunityReviewComposeOpening() => McLoading(
                semanticLabel: l10n.communityReviewComposeTitle,
              ),
              CommunityReviewComposeSessionEnded() => Column(
                children: [
                  Expanded(
                    child: McEmptyView(
                      title: l10n.communityReviewComposeSessionEndedTitle,
                      message: l10n.communityReviewComposeSessionEndedMessage,
                    ),
                  ),
                  Padding(
                    padding: McInsets.screen,
                    child: McButton(
                      key: closeKey,
                      label: core.commonClose,
                      onPressed: () =>
                          bloc.add(const CommunityReviewComposeEvent.close()),
                      expand: true,
                    ),
                  ),
                ],
              ),
              CommunityReviewComposeEditing(:final wizard) => _StepBody(
                step: step,
                wizard: wizard,
              ),
            },
            bottomNavigationBar: switch (state) {
              CommunityReviewComposeEditing(:final wizard) => _StepBar(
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
  final WizardState<ReviewId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityReviewComposeL10n.of(context);
    final bloc = context.read<CommunityReviewComposeBloc>();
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
            field: form.fieldOf<String>(CommunityReviewComposeFields.headline),
            label: l10n.communityReviewComposeHeadlineLabel,
            onChanged: (v) => bloc.add(
              CommunityReviewComposeEvent.fieldChanged(
                CommunityReviewComposeFields.headline,
                v,
              ),
            ),
            onTouched: () => bloc.add(
              const CommunityReviewComposeEvent.touched(
                CommunityReviewComposeFields.headline,
              ),
            ),
            errorMessage: (e) => fieldErrorMessage(
              CommunityReviewComposeFields.headline,
              e,
              l10n,
            ),
            textInputAction: TextInputAction.next,
          ),
        ],
        1 => [
          McFormTextField(
            field: form.fieldOf<String>(CommunityReviewComposeFields.body),
            label: l10n.communityReviewComposeBodyLabel,
            onChanged: (v) => bloc.add(
              CommunityReviewComposeEvent.fieldChanged(
                CommunityReviewComposeFields.body,
                v,
              ),
            ),
            onTouched: () => bloc.add(
              const CommunityReviewComposeEvent.touched(
                CommunityReviewComposeFields.body,
              ),
            ),
            errorMessage: (e) =>
                fieldErrorMessage(CommunityReviewComposeFields.body, e, l10n),
            textInputAction: TextInputAction.next,
          ),
        ],
        2 => [
          Text(
            '${l10n.communityReviewComposeHeadlineLabel}: ${form.fieldOf<String>(CommunityReviewComposeFields.headline).value ?? ''}',
            key: const ValueKey<String>(
              'community_review_compose.review.headline',
            ),
          ),
          Text(
            '${l10n.communityReviewComposeBodyLabel}: ${form.fieldOf<String>(CommunityReviewComposeFields.body).value ?? ''}',
            key: const ValueKey<String>('community_review_compose.review.body'),
          ),
          if (wizard.isCompleting)
            McLoading(
              key: savingKey,
              semanticLabel: l10n.communityReviewComposeSaving,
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
  final WizardState<ReviewId> wizard;

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityReviewComposeL10n.of(context);
    String stepLabel(int step, int total) =>
        l10n.communityReviewComposeStep(step, total);
    final next = wizard.isLast
        ? l10n.communityReviewComposeCreate
        : l10n.communityReviewComposeNext;
    if (wizard.stepIndex != step) {
      return McWizardStepper(
        currentStep: step,
        stepCount: wizard.stepCount,
        stepLabel: stepLabel,
        backLabel: l10n.communityReviewComposeBack,
        nextLabel: l10n.communityReviewComposeNext,
        onBack: null,
        onNext: null,
      );
    }
    final bloc = context.read<CommunityReviewComposeBloc>();
    return McWizardStepper.fromState(
      wizard,
      stepLabel: stepLabel,
      backLabel: l10n.communityReviewComposeBack,
      nextLabel: next,
      finishLabel: next,
      onBack: () => bloc.add(const CommunityReviewComposeEvent.back()),
      onNext: () => bloc.add(
        wizard.isLast
            ? const CommunityReviewComposeEvent.submit()
            : const CommunityReviewComposeEvent.next(),
      ),
      onBlockedNext: () =>
          bloc.add(const CommunityReviewComposeEvent.blockedNext()),
      blockedHint: l10n.communityReviewComposeBlockedHint,
    );
  }
}
