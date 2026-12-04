import 'package:discovery_home/src/domain/model/discovery_home.dart';
import 'package:discovery_home/src/domain/model/discovery_home_analytics.dart';
import 'package:discovery_home/src/presentation/bloc/issues_bloc.dart';
import 'package:discovery_home/src/presentation/widget/discovery_home_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The issues section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class IssuesSection extends StatelessWidget {
  const IssuesSection({super.key});

  static const _section = DiscoveryHomeSection.issues;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryHomeL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return DiscoveryHomeSectionFrame(
      section: _section,
      title: l10n.discoveryHomeIssues,
      child: BlocBuilder<IssuesBloc, IssuesState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.discoveryHomeSectionLoading(l10n.discoveryHomeIssues),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.discoveryHomeIssuesEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.discoveryHomeIssuesError,
            error: error,
            onRetry: () =>
                context.read<IssuesBloc>().add(const IssuesEvent.retry()),
          ),
          ready: (issues) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: issues.length,
            itemBuilder: (context, i) => _IssueCard(issue: issues[i]),
          ),
        ),
      ),
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({required this.issue});

  final Issue issue;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('discovery_home.issues.${issue.id.value}'),
    title: issue.title,
    image: issue.cover,
    onTap: () => context.read<IssuesBloc>().add(IssuesEvent.open(issue)),
  );
}
