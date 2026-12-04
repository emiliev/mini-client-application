// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/l10n/help_glossary_l10n.dart';
import 'package:help_glossary/src/presentation/bloc/term_preview_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the term's term), for tests.
const termPreviewTitleKey = ValueKey<String>(
  'help_glossary.preview.title',
);

/// Key of the preview's term art, for tests.
const termPreviewArtKey = ValueKey<String>('help_glossary.preview.art');

/// The in-flow preview of one term (a flow page, not a route): its art,
/// its term and its actions, each of which leaves the feature. The
/// flow keys it by the term's id, so another term gets a new page
/// and blocs.
class TermPreviewPage extends StatelessWidget {
  const TermPreviewPage({required this.term, super.key});

  /// The flow state's selection.
  final Term term;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<TermPreviewBloc>(parameter: term),
      child: const _TermPreviewContent(),
    );
  }
}

class _TermPreviewContent extends StatelessWidget {
  const _TermPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = HelpGlossaryL10n.of(context);
    return BlocBuilder<TermPreviewBloc, Term>(
      builder: (context, term) => Scaffold(
        appBar: McAppBar(
          title: term.term,
          titleKey: termPreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: termPreviewArtKey,
                    image: term.picture,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.helpGlossaryPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<TermPreviewBloc>().add(
                      const TermPreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
